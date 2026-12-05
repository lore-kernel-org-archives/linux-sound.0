Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464930;
	b=sgVenGKKVCA1auefQ6oZIxn94erD6MPTJJOMKYQq1NzUUeEgbG3E5kxPAgj6cZeacPnc
	 /ALWZQLniPBAONcdSaJ9zcpekWT1Gh3IjtKO7OZic4CLjzpAXnGRK+DssZQ8VMro0Asyo
	 tIXxwV5pOvftUxYC2fTJC7cCivltwGD873d+02DfGnB03/SrPKHh2zTYZjs81LuFiFwzm
	 b8Qz19wnbT+eSiesjeezwhCVj+uZ+q2OUvZmRBTI9I3Iuz0KNsyN1qtmiCdLRxuTYpOEb
	 nX2yrh05wnqpd/BKpCyeJKfV2ArJ8D+2JAa+aRRupfKTeYtFavebnAuJtqUVrUPCSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Content-Type:
	 Content-Transfer-Encoding:Mime-Version:Subject:Message-Id:Date:Cc:To:
	 X-Mailer;
	bh=hAlYX2Em2mk7oUjPK2aK0w0HGNQTzi+gBhhK16Y2Tjc=;
	b=eJkCI49UOv06pJGcnbUFgGKA7BjHBY4CRkbZcSC9YkgADdt5Jm+7RLQQ5xLgcFXhaD4J
	 cYn+igdPqV9E+bJvfPQD3dffV9OAX1Mqv213ZnbcCxd/s03XPpjElOHdcuogPdBbJ6/kw
	 o1q6asDXzi4PYUdWeDmDVHHSeltPnevhy5n2AV6nenHDe9VzZBmGyMWYvDEDWtq8c+2XH
	 F5pNURkMXMLjE4DMrHNyixdY/Vn1ip+gz8cNX5kjgj88171fjFExWMvrl1k1d4WIuNKXO
	 kkK9NFYQrwsWy6OJ/F0moVnH522kPMFCj0V2u7WBF6RQmTGVFAPIylMECyoxJey2oEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQeNGpqK;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B00E606A322
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 10:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B00E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQeNGpqK
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14506905e9.2
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 02:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464928; x=1797069728; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAlYX2Em2mk7oUjPK2aK0w0HGNQTzi+gBhhK16Y2Tjc=;
        b=CQeNGpqKbHVO5SsZs9kMDqGDQQWH3z6vTcyVSSmO8WSXAPe+lA6NYVxdScLeqKCHAA
         gSJEf5NWa5ay2ePpcIH2lH5xtqowjZeB+qVv+rH/XoJgFzS3xjJiZZ0Pf+lRBtC4Ii20
         9fgyvCINNtXtJqYwwzZ3COP53y0nYnZcbQgS/rVYtNIQT4Z1WML2ooxQt8kvcUNYYY7r
         Cj30JMh+CujCA7RXumvb6B+iiFqPC8we0/Q+i4Jc3tkeWa1blU+nKqEq2I5zKs0KENgU
         qvLbrgowoNZ7rx8dXL9wpTmrdUqMkpHBCOup2mO9eU8dubdxfu1NaCss+G9E4OcmkmAD
         4Mxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464928; x=1797069728;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAlYX2Em2mk7oUjPK2aK0w0HGNQTzi+gBhhK16Y2Tjc=;
        b=hO0acewwzW/qEwsauVRVJjbgUWjsqV0g46GroVoIYSPzYHGB4Ay3NkugP97NH9P370
         Y8W4m3SHQ1hyLGjzTVCBexmW7R3rJFt9+TcVkQLtcVHG61bd0FEf8YkqGRQY2F/bA4e6
         9CYtiwDTO+4DcFehwA15O27/Y26DExDR+yzgOhkscn+gk75EPe9j2ckn3TKR0lL8wpwN
         bR/JSocVbAVtkw2nrXyQfmWMfsR/yl7hxKDoiIqzxssDojnGOC7zdk11bCvRcCCLrjOs
         m7Vihd9Z7WvhmWpqso0hXgdKR/XWh6JOpviP3/1JGQD9i24LLopSCMzBJL08APZHGfmA
         TboQ==
X-Gm-Message-State: APuU4Z+Iza79KDMo7v8TtQVXOEEJir7HEnSExg4AM+XVGqYsbuYB9y29
	7otCAxD690k0XPKCMZr/DDWAiD1iw3O2vwVbR+B1TummJkdH1iME8xu7
X-Gm-Gg: AZFdTZdBdrJBbUQj6lRWIV3JWyvbsSrQDYtZy6YR+l5nz33aXUpG1jAdjoh11gMLmZm
	Lz+BzSN83EoIrt1Z+sUnRwlxLIEQ7JlbqGhMqys9DNqTttmphZmjgR+Nxp68NBIe7Jg7UiKjWF0
	EAKqwHXAR5U4n8seUwwLPQ22BBnpxYsInRD96AHD6pFiZKY5DXlZExHlweMfDodnQNjspLv5awG
	Emie01Yyq86r++p9hnxhcomnGhdsNU8jQYXE1OguweprFSj6wwo3k3CfrVL8ONBLbKdb5uBOF7Y
	y1ZNPWJowsGbAnzHcVUAuh3tzo9zMNuD7motmEfSbiRiBlqX6dbbgsmQ22TSIiyNjUDApLnXl0Q
	zVfIdQVU+OpYvsVT7/GdfnhWmmlU7Mh4AN+avGlSoE++6iq3RJvpT2UfnazlGHMg2P/zxBstHO9
	y8IhXplzdCXg9GetIg9D1zav4ylebm5aN3K+LKvcGIZ3xcb021mbT5Qo5JCfCLEqg4bIUM/C2yr
	7flQ+/OHh+XRofvhDmBbTyi1xebJ2N6Lm25EodLQTXrlolbDx067VuKlGqbevqbfAevqYzS72l5
	NE5DsVzPuMmwf3KYSwfXe2DuIlWa1UW5M5hb8u6bwmgPB9tdhXfaoZRkwvCB
X-Received: by 2002:a05:600c:3544:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bbeb8bf40bmr90511935e9.6.1796464928290;
        Sat, 05 Dec 2026 02:02:08 -0800 (PST)
Received: from smtpclient.apple (mail.imdj.hu. [81.182.252.100])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm222008395e9.15.2026.12.05.02.02.07
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sat, 05 Dec 2026 02:02:07 -0800 (PST)
From: =?utf-8?B?R8OhYm9yIFTDs3Ro?= <tothtechnika@gmail.com>
Content-Type: text/plain;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81\))
Subject: [PATCH] ALSA: usb-audio: Add native DSD quirk for TT-DAC (16d0:15a4)
Message-Id: <85CEBC7C-9612-4C8F-9846-CEC8A492708A@gmail.com>
Date: Sat, 5 Dec 2026 11:01:56 +0100
Cc: linux-sound@vger.kernel.org
To: tiwai@suse.de
X-Mailer: Apple Mail (2.3826.700.81)

TT-DAC is a USB Audio Class 2.0 DAC (async, explicit feedback endpoint)
using an NXP i.MX RT1011. It has its own USB ID, 16d0:15a4 (a PID
allocated under MCS Electronics' 16d0 vendor ID).

The streaming interface has these alternate settings:

alt 1: 32-bit PCM
alt 2: 24-bit PCM (4-byte slots)
alt 3: native DSD, Type I, bmFormats =3D RAW_DATA, 32-bit slots,
DSD_U32_BE byte order

For native DSD the clock source is set to the DSD bit rate / 32
(e.g. DSD64: 88200 Hz, DSD128: 176400 Hz, DSD256: 352800 Hz).

Without a quirk the kernel does not expose the alt 3 as a DSD format,
so players cannot use native DSD on Linux and fall back to DoP.
This is the same layout as the other devices in the altsetting =3D=3D 3
group, so add it there.

Tested with native DSD64, DSD128, DSD256 and DSD512 (clock rates
88200, 176400, 352800 and 705600 Hz)


Signed-off-by: G=C3=A1bor T=C3=B3th <tothtechnika@gmail.com>
---
sound/usb/quirks.c | 1 +
1 file changed, 1 insertion(+)

--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ snd_usb_interface_dsd_format_quirks(...)
case USB_ID(0x16d0, 0x09dd): /* Encore mDSD */
+ case USB_ID(0x16d0, 0x15a4): /* TT-DAC (TothTechnika) */
