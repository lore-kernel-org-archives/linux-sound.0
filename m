Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798839671;
	b=pjNwk+9+8FAvgzXeJdZDYgmIiIMK/dkX5Ljw2GftCvrjmy5wlc6a930QwldJc/POJ+/W
	 bIxfus3dRF1RiQhQ1h1rG1mKuJyHxy0rFZHfrKASV+v+oCV8t4FkwW9r8/uoYnsAHOoqK
	 +1M6AHSEOO2b6a1GaOQzkg4AWPEuCV7DlJDaYOA+e96F3/jhF+S8NEDu3zXpdWmc3QuZu
	 Yyrw1fS/CtEpAcenf3XiYKGMQ3po0JRVrv2QetUoqOTRiy7/7XqJ/mXkY6ANWmBhRQb8U
	 ujcx+wlzHJgQNtv2eZa5bvzD9L0PZvACFKvvj2uX5TzvcKtOLAtii4RgDzXOo427Z1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798839671;
	h=DMARC-Filter:Received:Content-Type:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 DKIM-Signature;
	bh=KEgqRlPZ/5MsHYOikuWUPBqEvegF1PTACJPURN/RfZo=;
	b=AgAMDksKlrEIbimcS4lQ6k0N63vsAWPJd63t5k75nc2j9Gh84kXT8y9hChapuDQOIZAp
	 y+fthT8Wo+ijHu+PLyx6hFeN8KOfDNGDv8R8QJ0Hfn4DjIfuhOPqdaMW6Zo117c2+Km0r
	 JlVjfslETlJqzkyInmMNwlzVaBbKXV2bfizot2JT9MaxF5JjleZOmoQfJ8RcX4Oqa7UbD
	 jRxV5e61oJHkJU1MgSjuddYHirmAcSaE/aPNR/kUal0Wh2P/C2BEOycj5hDDKY5eEG2hF
	 jf3KTvwYkwnV0OwxcodZgbs/iCZsk+eqg1Hz6DJdn1s1mGzVArnd37siIiABfZ71fLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=oyXGaJau;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7670F606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 21:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7670F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=oyXGaJau
Received: from [192.168.2.221] (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 749254C442F80E;
	Fri, 01 Jan 2027 22:40:54 +0100 (CET)
Content-Type: multipart/mixed; boundary="------------P09B1P60rdZvuNcjJoVdUucA"
Message-ID: <e56786fc-011d-4a26-bdfe-4f4c4dc979a4@molgen.mpg.de>
Date: Fri, 1 Jan 2027 22:40:53 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ASoC: hdmi-codec: Don't parse an empty ELD on plug-in
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>, linux-sound@vger.kernel.org
References: <20270101213459.156928-1-pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20270101213459.156928-1-pmenzel@molgen.mpg.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798839655; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=KEgqRlPZ/5MsHYOikuWUPBqEvegF1PTACJPURN/RfZo=; 
	b=oyXGaJauC4mol6lVT+u5el+ZHr8AFFkbiTSnILZKciqyaKEo45t3h9FDa9De5OYc0o3APOGT1UnV
	jGwIZxx6J1/u4HiQwN/v5iFoiuRhgspQ8qqLyTYOTSTuOKhBvANhGmp2HwKN3tfE7dp805xQZ1BcAG
	Z3HjVzRg+6aFEL9s4LRmdRjztZN/IHNjYXCv/wYJLjpHapU7csC73rZEJL1pA4v2QErCY9yQDs9HcO
	4x+lfWGMceliTOCyBpPpX6tfrI6QF6v+KZiwtIfwcDalsrqNoWQapGMuvDC0ee9o3/VDsSIwePkuP9
	mAA9L6ANAvruMWt4DnxuEprX+h8mbVug==

This is a multi-part message in MIME format.
--------------P09B1P60rdZvuNcjJoVdUucA
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Dear Linux folks,


As announced, here is how I tested the patch without a display.

The module only works on MT8173. It contains a copy of `struct mtk_cec`, 
which has to match drivers/gpu/drm/mediatek/mtk_cec.c. No HDMI cable may 
be connected.

1. Build the attached module hpdemu.c with a Makefile containing `obj-m 
:= hpdemu.o`:

     make -C /lib/modules/$(uname -r)/build M=$PWD modules

2. As root, override the EDID with the one at the end of this message, 
saved as tv.hex (1920x1080, LPCM, name EMULATED-TV), and load the module:

     xxd -r -p tv.hex > /sys/kernel/debug/dri/0/HDMI-A-1/edid_override
     insmod hpdemu.ko

3. Plug in, enable the output (here in an X session), unplug, and repeat:

     echo 1 > /sys/module/hpdemu/parameters/plugged
     xrandr --output HDMI-1 --auto --same-as eDP-1
     cat /proc/asound/card0/eld*
     echo 0 > /sys/module/hpdemu/parameters/plugged
     xrandr --output HDMI-1 --off
     dmesg | grep 'Unknown ELD version'

4. Clean up:

     rmmod hpdemu
     printf reset > /sys/kernel/debug/dri/0/HDMI-A-1/edid_override

`mediatek-hdmi-ddc 11012000.i2c: ddc line is busy!` is expected, as no 
display answers.

Without the patch, `Unknown ELD version 0` was logged six times on the 
first plug-in and four times on the second, with it not at all.

With only this patch, the ELD file stays empty until a stream is opened. 
Filling it in once the output is enabled needs a separate mtk_hdmi 
patch, which I am going to send to the DRM list.

tv.hex:

00ffffffffffff0015b534120000000001240103806a3f780aee91a3544c
99260f505400000001010101010101010101010101010101023a80187138
2d40582c450024724200001e000000fc00454d554c415445442d54560a20
000000fd00184b0f5011000a202020202020000000100000000000000000
000000000000013c020314c14190230907078301000065030c001000023a
801871382d40582c450024724200001e0000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000
000000000000000000000000000000000000000000000000000000000000
0000000000000000000000000000006a


Kind regards,

Paul


PS: AI disclaimer: The module and these instructions were written with 
the help of an LLM coding assistant (Claude Code, claude-opus-5-6).
--------------P09B1P60rdZvuNcjJoVdUucA
Content-Type: text/x-csrc; charset=UTF-8; name="hpdemu.c"
Content-Disposition: attachment; filename="hpdemu.c"
Content-Transfer-Encoding: base64

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb25seQovKgogKiBocGRlbXU6
IGVtdWxhdGUgcGx1Z2dpbmcgaW4gYW4gSERNSSBkaXNwbGF5IG9uIE1UODE3MywgdGVzdCB1
c2Ugb25seQogKgogKiBQb2ludHMgdGhlIENFQyBkcml2ZXIgYXQgYSBmYWtlIHJlZ2lzdGVy
IHBhZ2UsIGluIHdoaWNoIHRoZSBob3RwbHVnIGJpdHMgY2FuIGJlIHNldCwgYW5kIGNhbGxz
CiAqIGl0cyBob3RwbHVnIGNhbGxiYWNrIGFzIHRoZSBpbnRlcnJ1cHQgdGhyZWFkIGRvZXMu
IFdyaXR0ZW4gd2l0aCBhbiBMTE0gKENsYXVkZSBDb2RlKS4KICovCiNpbmNsdWRlIDxsaW51
eC9jbGsuaD4KI2luY2x1ZGUgPGxpbnV4L2RlbGF5Lmg+CiNpbmNsdWRlIDxsaW51eC9pbnRl
cnJ1cHQuaD4KI2luY2x1ZGUgPGxpbnV4L21tLmg+CiNpbmNsdWRlIDxsaW51eC9tb2R1bGUu
aD4KI2luY2x1ZGUgPGxpbnV4L29mLmg+CiNpbmNsdWRlIDxsaW51eC9vZl9wbGF0Zm9ybS5o
PgojaW5jbHVkZSA8bGludXgvcGxhdGZvcm1fZGV2aWNlLmg+CgojZGVmaW5lIFJYX0VWRU5U
CTB4NTQKI2RlZmluZSBIUERfQklUUwkoQklUKDI1KSB8IEJJVCgyNCkpCgovKiBDb3B5IG9m
IHRoZSBzdHJ1Y3R1cmUgaW4gZHJpdmVycy9ncHUvZHJtL21lZGlhdGVrL210a19jZWMuYyAq
LwpzdHJ1Y3QgbXRrX2NlYyB7Cgl2b2lkIF9faW9tZW0gKnJlZ3M7CglzdHJ1Y3QgY2xrICpj
bGs7CglpbnQgaXJxOwoJYm9vbCBocGQ7Cgl2b2lkICgqaHBkX2V2ZW50KShib29sIGhwZCwg
c3RydWN0IGRldmljZSAqZGV2KTsKCXN0cnVjdCBkZXZpY2UgKmhkbWlfZGV2OwoJc3Bpbmxv
Y2tfdCBsb2NrOwp9OwoKc3RhdGljIHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXY7CnN0
YXRpYyBzdHJ1Y3QgbXRrX2NlYyAqY2VjOwpzdGF0aWMgdm9pZCBfX2lvbWVtICpyZWFsOwpz
dGF0aWMgdm9pZCAqZmFrZTsKc3RhdGljIGJvb2wgcGx1Z2dlZDsKCnN0YXRpYyBpbnQgcGx1
Z2dlZF9zZXQoY29uc3QgY2hhciAqdmFsLCBjb25zdCBzdHJ1Y3Qga2VybmVsX3BhcmFtICpr
cCkKewoJYm9vbCBvbjsKCWludCByZXQgPSBrc3RydG9ib29sKHZhbCwgJm9uKTsKCglpZiAo
cmV0KQoJCXJldHVybiByZXQ7CglpZiAoIWNlYykKCQlyZXR1cm4gLUVOT0RFVjsKCglXUklU
RV9PTkNFKCoodTMyICopKGZha2UgKyBSWF9FVkVOVCksIG9uID8gSFBEX0JJVFMgOiAwKTsK
CXBsdWdnZWQgPSBvbjsKCWNlYy0+aHBkID0gb247CgljZWMtPmhwZF9ldmVudChvbiwgY2Vj
LT5oZG1pX2Rldik7CglyZXR1cm4gMDsKfQoKc3RhdGljIGNvbnN0IHN0cnVjdCBrZXJuZWxf
cGFyYW1fb3BzIHBsdWdnZWRfb3BzID0geyAuc2V0ID0gcGx1Z2dlZF9zZXQsIC5nZXQgPSBw
YXJhbV9nZXRfYm9vbCB9Owptb2R1bGVfcGFyYW1fY2IocGx1Z2dlZCwgJnBsdWdnZWRfb3Bz
LCAmcGx1Z2dlZCwgMDYwMCk7CgpzdGF0aWMgaW50IF9faW5pdCBocGRlbXVfaW5pdCh2b2lk
KQp7CglzdHJ1Y3QgZGV2aWNlX25vZGUgKm5wID0gb2ZfZmluZF9jb21wYXRpYmxlX25vZGUo
TlVMTCwgTlVMTCwgIm1lZGlhdGVrLG10ODE3My1jZWMiKTsKCXN0cnVjdCBtdGtfY2VjICpj
OwoKCXBkZXYgPSBucCA/IG9mX2ZpbmRfZGV2aWNlX2J5X25vZGUobnApIDogTlVMTDsKCW9m
X25vZGVfcHV0KG5wKTsKCWMgPSBwZGV2ID8gcGxhdGZvcm1fZ2V0X2RydmRhdGEocGRldikg
OiBOVUxMOwoJLyogQ2hlY2sgdGhlIGxheW91dCBiZWZvcmUgdXNpbmcgaXQgKi8KCWlmICgh
YyB8fCBjLT5pcnEgIT0gcGxhdGZvcm1fZ2V0X2lycShwZGV2LCAwKSB8fCAhYy0+aHBkX2V2
ZW50IHx8ICFjLT5oZG1pX2RldiB8fAoJICAgICFvZl9kZXZpY2VfaXNfY29tcGF0aWJsZShj
LT5oZG1pX2Rldi0+b2Zfbm9kZSwgIm1lZGlhdGVrLG10ODE3My1oZG1pIikgfHwKCSAgICAo
cmVhZGwoYy0+cmVncyArIFJYX0VWRU5UKSAmIEhQRF9CSVRTKSkgewoJCXByX2VycigiaHBk
ZW11OiBubyBtYXRjaGluZyBDRUMgZGV2aWNlLCBvciBhIGRpc3BsYXkgaXMgY29ubmVjdGVk
XG4iKTsKCQlnb3RvIGVycjsKCX0KCglmYWtlID0gKHZvaWQgKilnZXRfemVyb2VkX3BhZ2Uo
R0ZQX0tFUk5FTCk7CglpZiAoIWZha2UpCgkJZ290byBlcnI7CgoJcmVhbCA9IGMtPnJlZ3M7
CglkaXNhYmxlX2lycShjLT5pcnEpOwoJYy0+cmVncyA9ICh2b2lkIF9faW9tZW0gKilmYWtl
OwoJY2VjID0gYzsKCXByX2luZm8oImhwZGVtdTogcmVhZHlcbiIpOwoJcmV0dXJuIDA7CmVy
cjoKCWlmIChwZGV2KQoJCXB1dF9kZXZpY2UoJnBkZXYtPmRldik7CglyZXR1cm4gLUVOT0RF
VjsKfQoKc3RhdGljIHZvaWQgX19leGl0IGhwZGVtdV9leGl0KHZvaWQpCnsKCWlmIChwbHVn
Z2VkKQoJCXBsdWdnZWRfc2V0KCIwIiwgTlVMTCk7CgljZWMtPnJlZ3MgPSByZWFsOwoJZW5h
YmxlX2lycShjZWMtPmlycSk7CgkvKiBMZXQgYSBkZXRlY3Rpb24gdGhhdCBzdGlsbCB1c2Vz
IHRoZSBwYWdlIGZpbmlzaCAqLwoJbXNsZWVwKDIwMCk7CglmcmVlX3BhZ2UoKHVuc2lnbmVk
IGxvbmcpZmFrZSk7CglwdXRfZGV2aWNlKCZwZGV2LT5kZXYpOwp9Cgptb2R1bGVfaW5pdCho
cGRlbXVfaW5pdCk7Cm1vZHVsZV9leGl0KGhwZGVtdV9leGl0KTsKTU9EVUxFX0RFU0NSSVBU
SU9OKCJIRE1JIGhvdHBsdWcgZW11bGF0aW9uIGZvciBNVDgxNzMiKTsKTU9EVUxFX0xJQ0VO
U0UoIkdQTCIpOwo=

--------------P09B1P60rdZvuNcjJoVdUucA--
