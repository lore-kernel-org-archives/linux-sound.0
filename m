Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795939951;
	b=pGOUXEWeKHho1RjlejnnA4XL6ghDNO3IM1iXmJ/QRlCMfO4K6NFnyuBG6DWIHQqdGgXR
	 6bltX+CbY1VxijTjLvD8gBmcrn+9Vh7OCP45eP9Msd/XDItYAPXgHC5ok8iq3gOYAwXLd
	 yFPtvnKyrTvCg2VgDzM63IyaL1UaOrZAadk4PoKdlFIupyV2t1V6hvsN1rLqK66LuJByZ
	 GixT+0UyDDYJhU2B6awDFYYWzZ/7EVe/DCMmKSm7owciaoRNsGAWJQV1x9OPg4dv0ZxkQ
	 7VFLpfitSVx/iWvShLI83jYTjV3SCNjzRioRHpgajeZQsxOCzHaKBcxwylRLdRvyGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795939951;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Content-Language:
	 From:To:Subject:Content-Type:Content-Transfer-Encoding;
	bh=zZG0ts+gVTrnxYCWuOSx9tCdLpjwbb7JZMTV5RxdQyk=;
	b=43f8pZDqjgsowksNxIye2GlIIZV/Cut5DeAuy2kWWWzg4v/+QlDRXVxZIekY1gPKldoP
	 TF+ZjqkXingShSNm22hSsw6Z3g8JzS0hSNRWhh1W7WbR+KPK7kgdNsjjVQUwRXgBkAhpb
	 pfd2Ml7mjEu8Uei8mB78iWGDJUJtgEearbLXPrxvpFvwzZIWblSNwE1BBkrQzhmdllOXJ
	 bHb+3yXqi6zA8I7J9fBtBBW66Bll+Z/fqI6OXtGrmUXdmLtKKpkBnO7ArF7zgVCjwN12F
	 vHcrAO62+5ehC58il1/QxwplEQiPURD/OMAMcCBxRqLuFtocrQK2UJdpuuIFjr2b+MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilias.sh;
	spf=pass smtp.mailfrom=ilias.sh;
	dkim=pass header.d=ilias.sh header.i=@ilias.sh header.a=rsa-sha256 header.s=fm1 header.b="p/MPy0Yi";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="NS/+EfNe";
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C121606A31C
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 08:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C121606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ilias.sh
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilias.sh
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ilias.sh header.i=@ilias.sh header.a=rsa-sha256 header.s=fm1 header.b=p/MPy0Yi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=NS/+EfNe
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id A4187EC0950
	for <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 03:12:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Sun, 29 Nov 2026 03:12:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilias.sh; h=cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1795939949; x=1796026349; bh=zZG0ts+gVT
	rnxYCWuOSx9tCdLpjwbb7JZMTV5RxdQyk=; b=p/MPy0Yiauevo/YGzeuSlcW/SS
	du3xmuUKVHMniiVtFu51/v44NN+Ba9lq+IYV/GPpzpghcI1quv6kNmv58Oz1TggR
	LDPBXWkZ9TwNUTie9xMYVE2uYZA4i6JhAXeg+NOzsMiTDU75f46d9O0kKBcAgBzE
	Ct5OKNY51LBuHhVYX0U9AGRaryDfkQBs4XQab3clSBsQojZIrEQ+ZoP2u/zwQRSl
	Tswe97NvmE0JFNfDdxFt+BFjpiF+yTJYze4nlDBzeDXqg7+UDIxmMusGrqab6t6w
	Dltt3BXwgr6zLYGRJkSt5nv4pGD+5VKxyUCaN1hFiTLl1/Zl8JeC0FCPaOew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795939949; x=1796026349; bh=zZG0ts+gVTrnxYCWuOSx9tCdLpjwbb7JZMT
	V5RxdQyk=; b=NS/+EfNeOivEkNQxkL+G191eJhnf2Ebp34+hqZHFbKVkz2pHDG9
	ZSNt8KLjICCzRqt0rb1eoYD0F3N83/Qdebd8t0RmIAkeBswBwiFka4hZThOF0sx1
	F3E1axAszc+RVCsTqpPX/jCTlHzlBr9WK5X2vgimYYbE7XyRGeLdvPvq7AX0LFn6
	2+s6PZzhwGEbewdPkntDOEdy0kQlUmHt30odZXqntvrVd0H8V1ww2s3GVL/MUIjY
	uMyMQUf7q5A+WZF3ZH66gLOrCG0kGXF3FdhYGPwRta/g/nOBALnx3YNjnn5IajVn
	dtUciwQOXyuiDzexlDfAzWf+jbTEdJ8E2SA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ilias.sh a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795939949; d=ilias.sh;
	mf=PGlsaWFzQGlsaWFzLnNoPg==;
	rt=PGxpbnV4LXNvdW5kQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:UzQtHOrWMv8jnAtDlX9tx0Xqo+czhV/QMaRLxBBiUhQrtL+
	ahBSC/oCVcJRwMESxsB64lUFAfaP2sFPqncyx4lZGzBENNJ3C5593xmTKN85/nHz
	7QGkbLlAFgaYtrkvjag6xMslY9da4YeBWWGIZBAafquejc00eXvXH/vw8fqbrAQ5
	dw4UIskI/g1n4YIH8mEQcRFcLDkKcHEn2FMLMIsM7r0erIHbDgIWsnhnZG+vFHYP
	cX/F5Q/1B5RYIrAyIGAVuDVu5jEIRpHCRssggkoPC2lrOSpl1k3i4zaX+xy7A/97
	VlzgiURyZh9TG/z7WukiwERVt7L0m1NbraqfsxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,message-id,mime-version,subject,to,user-agent;
Message-Instance: m=1; h=sha256:CLDXK8RKqMrHFidGUHTo1unAajmWhuq0bHr/3ztiji0=:3sfnIHkGNc1bUG+bnOtAxqOvK1U3unzNZXXLhyVEoVg=;
X-ME-Sender: <xms:bd4La9DUFbgOKTbhtV9JFAJ40IDuEUGdVGQDhUDXBSbbr8ZXbAMeUg>
    <xme:bd4LayeR3jRki1jBskqlSF3sT889PyQ-XuemWiUqEsjMTXZulsq1fcSh2mI54uAn2
    BPj1HSl_DHs99dGafssPSy_dqMnplnVjSsjbYAvf7OmVyNJFtZZvq2F>
X-ME-Received: <xmr:bd4La-NCQ5d_BLTSrLLPsGiuucHQWlK9A3KEXUzCkHcv2f3Y1CPg4lkMj8eAtNnKn83rjPWVG0TD5hyNdv7Uq7TtGcylSteGU4EtUF6xggsMl05b>
X-ME-Proxy-Cause: dmFkZTFlwvkYp7RymWTvP2guyPBSt/u0uwte++WLgNi8/FzmiQos6JsDi8W4jXjRBIiYLP
    x2MTGEw4eflmkRQFDOua7aiX0PxF2eYTHDrykGrfqlDv7ZLRO4EaIST23rxICzWAlGnqtg
    jkKHPTCEgPivDXHL3u8mcoZ9bhxHqnrrELGJLcH6CAbba+YZoPhv5R96fjp9KQYu5id71p
    bAsYzrjsqwfZvkC4z+tdc7orce8ue3N1KSPOnYj5/HKqxo0WTwW/gTBORPg1C9FMz44Ne7
    09/aUawskgG6mLlZo6JgYuryHm17MAFn5/SLX4bUCJkvFYilUGKH8LUA0Wp94KMPLXIuFb
    8pQ9WALkPgIIlvztsE922AOqUQUlnzGeU0xkq3XURa6gTFjN15vSf2OoVMwFVpixKS2ULS
    sEKb9HTPfzsruJ/nq8C/bkMnlfLWiemdNc7hKDzX30CATGtMunxl8tM1GWJiLV2XRZFN21
    H28EPVEGZcOSKsMhlcChwCkrQgdEf+yU62TzDsB1iOAm2jUQY4SNQOnsJ6DDjVww6OZKZr
    r2B/OYPM/l56JKtKSqcxJ4gRaA9Jog2A43MJsLw3Gk/j4w2Q+A/el82kyW0hCj0Q+FUwLZ
    fJs+FsfHPcAesOFEIVwCs/3NyDKaPFj3ksW/vWfKZYaADpQbwkXIOtjU6vnQ
X-ME-Proxy: <xmx:bd4La87tdMESzvTKWia60cyOTp9Gi6g3wmunHBA0hjfQ7tfoFxCpqA>
    <xmx:bd4LayJKfev5a8iw-clycrB5N3vhBOncEuHpmsJnM7-xVAT2AyCpng>
    <xmx:bd4La2cJ9mni7Vtb_JnlB3MwaTr9lKG8lQzEGnSYjCSdE_6jOMNVZg>
    <xmx:bd4La1eUJzZG0AoLGQxC3cDgY_5ngurjxpD-Jazmdbbaf6W6b0dhCg>
    <xmx:bd4La8BM2GvEBIUEGBJea9LExozsnD7MOXWzNjU2jiIq_BxglJ6yT31T>
Feedback-ID: i58b64b59:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-sound@vger.kernel.org>; Sun, 29 Nov 2026 03:12:29 -0500 (EST)
Message-ID: <59db356b-de4c-42c5-a44c-d750c8b1b373@ilias.sh>
Date: Sun, 29 Nov 2026 09:12:27 +0100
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
Content-Language: en-US
From: Ilias <ilias@ilias.sh>
To: linux-sound@vger.kernel.org
Subject: no audio output on Lenovo ThinkPad e14 gen 8 SN6140
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi all,

This is my first post to this list, so please bear with me.. :)

I have a new Lenovo ThinkPad E14 Gen 8 where neither the speakers nor 
the headphone jack produce any sound. The card is detected and playback 
looks completely normal (streams are
active, level meters move), and the internal microphone works fine, but 
nothing comes out of either output.

I found that three vendor register writes to node 0x1b fix both the
speakers and the headphones.

Some details about the machine;
Model:      Lenovo ThinkPad E14 Gen 8 (21Y6), BIOS R3AET28W (1.02)
Controller: Intel Core Ultra Processors (Series 3) HD Audio [8086:e428]
Codec:      Conexant SN6140, Vendor Id 0x14f11f87
Subsystem:  0x17aa513e
Driver:     snd_hda_intel (legacy HDA, not SOF)
Kernel:     7.3.4-300.fc45.x86_64 (Fedora 45 based)

As far as i can tell the driver doesn't pick a fixup for this model;
snd_hda_codec_conexant hdaudioC0D0: SN6140; picked fixup  for PCI SSID 
17aa:0000

If I run these while something is playing, the speakers start working
straight away, and the headphone jack works too;

hda-verb /dev/snd/hwC0D0 0x1b 0x300 0x042e
hda-verb /dev/snd/hwC0D0 0x1b 0x300 0x130a
hda-verb /dev/snd/hwC0D0 0x1b 0x300 0x12a0


I'm now applying them through the patch loader, and audio works from
boot and after suspend/resume;

[codec]
0x14f11f87 0x17aa513e 0

[verb]
0x1b 0x300 0x042e
0x1b 0x300 0x130a
0x1b 0x300 0x12a0

Credit for these values goes to 'hristogochev', who says theyy come from 
the codec init sequence in the Windows driver; 
https://github.com/hristogochev/thinkpad-e14-gen8-sn6140-linux-audio-fix

I don't know what the individual registers do, only that the writes fix 
the problem on my machine.

Before finding this I tried a few other things, in case it's 
useful. None of them helped; snd_hda_intel.model=thinkpad (the fixup 
was applied but it stayed silent), driving all codec GPIOs high, 
setting EAPD and unmuting/rerouting the DACs (0x10/0x11) for pins 
0x16/0x17 and disabling runtime power saving 
(power_save=0, power_save_controller=N) so the codec never entered D3. 
In every case the codec state looked correct, with the pins enabled for 
output, EAPD set and the DACs unmuted and carrying the stream.


I suspect the ThinkPad E16 Gen 4 needs the same fix. Lenovo's Windows 
driver package (Senary Audio driver r35sa12w) maps SUBSYS_17AA513E to 
"LCFC E14G8 E16G6 (Kunlun2.0), PTL" and other people have reported the 
same problem with this subsystem ID;
- 
https://discourse.ubuntu.com/t/ubuntu-26-04-thinkpad-e14-gen-8-senary-sn6140-no-sound-from-internal-speakers-or-headphone-jack/89532
- https://github.com/omacom/omarchy/issues/6386

Would it be possible to add a fixup for 17aa:513e that sends these
verbs? I'm happy to test patches on this machine.


thank you and kind regards,

Ilias
