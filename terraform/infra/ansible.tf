#
# virtualab
#
# MIT License
#
# Copyright (c) 2025 NoRelect
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.
#

resource "ansible_group" "cluster" {
  name     = "virtuallab"
  children = ["jumphosts", "labboxes"]
}

resource "ansible_host" "jumphost" {
  name   = "jumphost"
  groups = ["jumphosts"]
  variables = {
    ansible_host = digitalocean_droplet.jumphost.ipv4_address
  }
}

resource "ansible_host" "labbox" {
  name   = "labbox-${count.index + 1}"
  groups = ["labboxes"]
  count  = local.config["digitalocean"]["labbox"]["count"]
  variables = {
    ansible_host = digitalocean_droplet.labbox[count.index].ipv4_address
  }
}