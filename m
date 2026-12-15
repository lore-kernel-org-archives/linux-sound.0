Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369152;
	b=Lqhv8SWR5oprBVRJFK5PEAmiXwwqdHCKN9GD+6miO+gx6u3B8KDDelXr32JmciDbX1I8
	 L2chGXifDgFm0Bw2cAZnksk5AqGC/lniKNHke0wSM725tHWnrhUF3hlfiomoDlTq4HZ9g
	 xDIEL8skpcsS0xHpp7spmKmYKffcKb4zhVfqXTog0E/wi0Yd8548W1U+sof4HDzqh3UM+
	 ySc/3cx5Rfmcw+riejlCKwNPBfFsyLcRAvhcAqNSE9IX5Fyr4GFGhFkci9UUD4GO7u/qP
	 FdXb6FRSDvc3xWfT1VtAeCvAvMZz4/tpNqAjQOvuJiOVAoJb23W9eY1LEzkSNKOWWgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
	b=k9zeLjNL4l4M6LXKQnm4VtxsVBXXzOCezQFPEZVJlAMhqNaIxBqW/uB0xtfwK37s1FVO
	 RQaWJgvtT2znHEIkogMRxtdHdP7pxLYTMDZDkZ1USAAO+gZaUqOErdyLT08TbHovA4f68
	 Hv8jpxwsEy2e/66uqOWfp0PaWdm20N1KPWXIKPBPR8r86PjP2rVRhlXnqkt1Ag3ScQ0mt
	 hs60kGOOMM1lXjvYsA8GLi5rCWH0bALnUwaJUyyPnjUOX4Y5X7U0RPu/+cWxX3UMTSh7B
	 wXnQJ2k5OLLKq5zmNqYws5u27rMptc1mxiCx6Q0hg4MY6KeozmykD9pT96LYk+4Txew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXzH9+35;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3963A606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 21:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3963A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kXzH9+35
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1414988d50.3
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:12:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797369151; cv=none;
        d=google.com; s=arc-20260327;
        b=bn+9hUqfWFQb6JjWNMhkPC11nJCgudGqTQC2dwyg7mqkwdYfwQLqbR/dRNhcpzxPhH
         0T4tZ85JK44r62tSRyHSm5BnrOlaPzPx3oPDNJ16hfq7XuIMnkhIZappKFgQGPRtDOQJ
         dFLQbe8kxZIF+JJCcna/17c+c2mgnG0rXNv2YUGumaokzjIQWqZ7/+og6wEMCpTrZmNq
         lAnkUdyKFs1JD6cGYQM2ynPIg/M72Z7vgyPnfdEX49S1/pxzkignD/Zn0/yptKQtlQ6U
         PjpZvB0dkKXBFUAFeKZunJOaMkahXExtZmXZiBMVF0Ijlucv7r/e2eHUnxdzoAdLIKQG
         Gh6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
        fh=Fm3kvrMxtZv5f52hLxmJhSC5MgAxAsVuFkifgnqeXBA=;
        b=JLVXtYg2OJu6ird8uktH87PAYmH4tHcFc7OApb50vn0iO96WE/K0hrcGWYmaQJV4tE
         WRAOw/esvTVF3CqR/GQXNl7zCnpkYYDyamgGsNMay+91UZGoRdw7iP2lcfJ7t38vsFrN
         OawutU7a1WDfhqvM/Onh2VKSwQmjtQLdJnsDGL6rFIC1b8Wc3MxuhiopwIKthw/K43Qf
         a6Is0zD194SnploCAM7Qz9D9R2DmFwWnfKg+rs/S9XFlG8jH+JPmteVtquK5U/D7yGx2
         /GUz9nv1kkyGqYvJEPbE6OFUB3M271BCOD82BVOHU5vOhu6nENOggU1hBRpmMGkev8hl
         juug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797369151; x=1797973951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
        b=kXzH9+35lo+uKMCdYqF4lpFCzqi2C21rZAscigYMO9Rcbtuel/9h+NndK320AoK05b
         q1vVpo29WUnjgoEP4t56eaRsjnZwkKIoHBavGoMeVPCoIWUzrPuvJJtyB6RClVl1Kghe
         N3SuB0T8hN3MDoJhj+AE245VteVCv1Wmb80pQaz41MuWR7pfZPCdyxbroGBE325oKLVJ
         LmvuCooWwByHNXNbkhaTl5Jat3L3RPtEOEPv+PY1bZW86aAhXGw9zMM+EL8p63RbPVf9
         Bi1Y3ITKiDZK2Sh+MwPBJlHcgiFeHhZ/1FcysUrcSDHdHrcg+LgwS4IXmOQvn0v0zSuu
         O/tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797369151; x=1797973951;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hZWmYvnfBSfkA5hoECJDMA43bxHJ3lewXYGZb5rK8Uc=;
        b=rdeWRjfBhuYVhwaJw54kD6v1s6wvXlNQxYvx8QTrerJKF5MrX7yaPowXOfyNDlywkq
         SnMAFTwA3IgyMrvYhnLuxPinyFCObcKt+Upnjdb+Voelz51H5oYurn7b3lwT7x4JShuU
         IfsG/3ltHEXj3NG3iF36lgrEWXeayy2sc8BbCmKcbT6SbVPkzpsdTwaNFcoMGbnC/J+v
         kv+bdWl5SiymXpJ2p5IFOP7/thtwxsDzixmf72BsQjki4B+UcMlEy4gPC8HAyJO4UKZv
         KWUx67BGYPKxkkTkCCjdwnANWMV6lVqIQVRs+hvF6RbGdXwbQMfHGvABlLS7oO9nFPAS
         czyg==
X-Gm-Message-State: AB4q+uGRz+infr6r3ejaJUstgEy9Qb/5rxn1/FdnsJJWUCx6dXuyMsuQ
	OuNoqbT8Mccj+59oeBrNoupaiH1IFJAZx4+2lbHKHuTkp9SEUeUBk5vmNnP9qrzMJsDtet4z3Tb
	AVGBxCjFfncSdhPk0lFpBC/0/sys/vXA=
X-Gm-Gg: AZFdTZfiSIXu8SrOsBSAtotHQ4mHX1TIjdbqdkb3JLRCfMbS9pZjcTAfFfKJsc/5jaS
	2h4xJq3jVfg+XnomHGRaVTHgAf5UFdWxeHDAmu5Fy2CxB32emQCyUmqSvp9FtE6hYKX6Y8ZcA9N
	qPy2qof5+1TqqV7xZGlwWvgfrOZZjs4diMOXNHjKnHjSt20YTnq8dyYEGjtKLFFVaheeHAZDyzw
	58FS8EPC61TIhx7oeSoAgME3sDO7kynbDlX6JCW9dpaPGCxV1SCpU5qgN1aOXS9T3vTZucX27j1
	Ol29ZmspSXmpwEmJwgNOPVf29NnAcp29L+YNX9dhfkj5h+9WZNss+yQVbH8ovXqyXcTffJjP+Wg
	BsFOijh3xkQY8p/OTS53mlwKyZnfzVuLrq95u316uCwtTweMQnRT3CRG7YR54uk/l0ziq4gH9ir
	A9+5n3oQ078Tmz6SUrGCm3vQ7jJnVnA9/94rBC6O2uulFMeCt60Wak/EpCDkTd/q7soHjSFMyHL
	jOrh0o6W+29Bbm33YYP/0ovC3lIPmlUtSoCDQ==
X-Received: by 2002:a05:690e:1208:b0:67e:5eb:5ce1 with SMTP id
 956f58d0204a3-680a4521e81mr98404d50.145.1797369151141; Tue, 15 Dec 2026
 13:12:31 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-xonar-u7mk2-output-v1-1-9f399baafb6d@gmail.com> <sashiko-outbox-271071@kernel.org>
In-Reply-To: <sashiko-outbox-271071@kernel.org>
From: =?UTF-8?Q?Martin_Lindel=C3=B6w?= <lindelowmartin@gmail.com>
Date: Tue, 15 Dec 2026 22:12:19 +0100
X-Gm-Features: Aa3M54oAThzwMxDdAWX9SNlMjQsOyLMH91ZMAFWJ0HRWaA2oZj7M0tEvWMfrI0A
Message-ID: <CAETbHo_9aYTfdXk1FoCpB2D1hZ5GTSK0SMxx6f+6sp8sCz9Htw@mail.gmail.com>
Subject: Re: [PATCH] ALSA: usb-audio: Add output mode control for ASUS Xonar
 U7 MKII
To: sashiko-reviews@lists.linux.dev, perex@perex.cz, tiwai@suse.com
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for the review. Sashiko's AI review of v1 reported the three
issues below; I have looked them over and prepared a v2.

Full review: https://sashiko.dev/#/patchset/20261215-xonar-u7mk2-output-v1-=
1-9f399baafb6d@gmail.com?part=3D1

> - [Medium] ALSA: usb-audio: snd_xonar_u7mk2_output_read() breaks resume
>   cache restore

snd_xonar_u7mk2_output_read() is removed in v2. The cache is no longer
cleared before each read, so the saved value is restored on autoresume,
and a failed read no longer loses it.

> - [Medium] ALSA: usb-audio: Xonar U7 MKII button changes desync with
>   resume restore

The button press arrives as a standard UAC2 status interrupt (alsactl
monitor shows the change), so the cache is dropped and the control is
notified. With PipeWire running, WirePlumber reads the control as soon
as it is notified, so the cache is filled again right away.

I tested it by switching with the button on the device, without reading the
control myself, and suspending to s2idle:

- with the device left plugged in, it kept its setting, and the
  chosen output was still selected after resume;
- with the device unplugged while suspended, it was reset on resume,
  and the output chosen with the button was restored.

So on a normal desktop system this works. The remaining gap is a
system without any user space mixer, e.g. a headless machine without
PipeWire: there, a button press just before suspend would not be
restored if the device loses power.

Should v2 cover that case too, e.g. by reading the control in the
mixer's suspend callback when the cache is not valid? I left it out
to keep the patch simple.

I could not test S3: on this machine deep suspend is aborted by an
unrelated amdgpu error.
> - [Medium] ALSA: usb-audio: missing mixer->lock in
>   snd_xonar_u7mk2_output_get()

get and put take mixer->lock in v2, like the generic mixer controls.

I will wait a few days for other comments before submitting v2.

Best regards
Martin Lindel=C3=B6w
