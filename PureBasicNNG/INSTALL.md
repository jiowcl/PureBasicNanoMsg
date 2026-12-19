# Install Nng  

Install the new version of NNG from github.  

```bash
sudo apt update
sudo apt install -y build-essential cmake ninja-build git
sudo apt install -y libssl-dev

git clone https://github.com/nanomsg/nng
cd nng
mkdir build && cd build

cmake -G Ninja -DBUILD_SHARED_LIBS=ON ..
ninja

sudo ninja install
sudo ldconfig

sudo cp -P libnng.so* /usr/lib/x86_64-linux-gnu/

sudo ldconfig
ldconfig -p | grep libnng
```
