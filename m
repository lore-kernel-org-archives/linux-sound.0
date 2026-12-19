Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673233;
	b=TpcF0VukV2Iv0LRfYWHU7VnkkfZM6fAysTO6aqtULjyeG75CoMdLH1xRzbvR8fYFMkAg
	 dHS6+iIY2tiI7If22lB8KCprnZIhvXiNB/mkBXjhzYgZ96hLgdYpTT/gYxmn+p3OuTAzi
	 nuPGdjfAs63nOYP4DfB1Eh+SJeorbQUaVYlUcAlVhhXtImVU+HTS+jlNK2kTNJC3WCzMb
	 8LxlS/egJhd661vUGa3ltZxUr0OTkH1Tk/CGzUbM7lnG/rlMyNQ3QAPo4khGS36yon9P1
	 DJapk6XQMmKI7iYT8voDHlSE8gLZFh2oMFqjDfTW0DQUxj222S3I1u5wqUUbTF2DB8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=anL32zbqhptBV4fyWINX2zAlF6KBAdA3CGt66Ohk8Xk=;
	b=4wCU5ytKxTk2JSpKbEItnzOrRVKWpvUd3mBkBhrdS3q/ucU/7V4Dd0WGbvJfqZuOOQ33
	 A37uGUtM/afBqYVDnA2dPJIZFp+aH+d4A2BuzEnCtR9aBcZWjQsq9qqMftdUW9S2dUf7C
	 ikjUtnN0lNTse5zNX0m4FbDI+kOpVMTBiv6jwp7rCAxFKB16T1CeDdgD56JF5N0L+Egik
	 9aBkoObUfgxDb6hInEVBi5MijAXpELxjS7rQci2YkZ5eqlJ6jMUWoDqy3F6VmBPM7Knim
	 YF/Ry95YT0PO2Y8fo59cOoOJwH/yn35uoACY/6sdD58pKoE81lL8X00qY5Ttj4R6iyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXJs3mvV;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4773C606A32F
	for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 09:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4773C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXJs3mvV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so20533515e9.0
        for <linux-sound@vger.kernel.org>; Sat, 19 Dec 2026 01:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673231; x=1798278031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=anL32zbqhptBV4fyWINX2zAlF6KBAdA3CGt66Ohk8Xk=;
        b=xXJs3mvVWdDvD5xSo4kqOlrF3xD1iMzfczoZ2RbKJpdQUk7TDH3CC0TL38AeSRTawU
         5CI//83WYME+HUYqsUNhl6MqHtKRiiz9AePG+Lf/t+ZoSchVPKjN/b7/EPw0oGpwsxjL
         dhDVs5B7gP7NFYbG4B3MUgbAk8Ors32E9ynvUOWaX5uRoIvBsvBLT2G7tBVD8OaOx38O
         wQhKlr77i1xjESgpKlolBu7VsL/I6QwzZ266CzD/Er+1qIkI8wTu/ILO83a0MF520ZLk
         jYCYeKn+uel5If7FLj8KFG0s8fwhviMLkZI5bYBw7eUM5zXQe51N25FVx/trz4CxidbY
         fNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673231; x=1798278031;
        h=content-transfer-encoding:content-type:subject:from:to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=anL32zbqhptBV4fyWINX2zAlF6KBAdA3CGt66Ohk8Xk=;
        b=mGATSVVKcmnLIMf/irmQ3c9vYgw7SHp9SIs00opbOBEDGM8tB/Km7SEDovbRVQws3l
         ITNhTTfkeorDLAQx462lBTgOdD/tXo4nRwF42ufci4oXEqERtYd6VjD/fRUc8sCHjTA3
         B0aZN/TdlEuRrAVImTlSxGHqcUF3sIrY+K+Nf+0zXFqy3MgdK51oPyzCJi1OywGW39p8
         Jdpao5WmNhLVl0xn4J1llKuy3hE1q78iA+LO/sQP9PbhcpwVms0feAM1+yAUzdl0L3jK
         YNGgGlGeP7n9HAYAI8J1VbAkILxYYuu4nikgwGm/lLBmIUS1rBM/fS2SG3aoItruoANL
         LS9A==
X-Gm-Message-State: AB4q+uFyv2z3uOea34EWWEGGX4F7Wm8752k2gBVc9zIO4tTZxBFrMSG6
	rIIo0c3jGRVf66SSbQKeoITH4ZfuIIb5Iiw96RUNwH14T8latawRDFgxBHROog==
X-Gm-Gg: AZFdTZeAdVe2aK5nCW3niorit8I+/qCOp7lDMci0Zw0gK0ir1QMf1gb5yFrC58BIj2T
	Ak/fAk+H3cSMKDb92rRZCHIOd3qtCzZhAAtYO6CxseehGTKTHGYrLkt/UiI8r54rRQWYiW6cnQb
	K/94ifuzZfgTX/9t+6UaEk8s8Cyxm2ZFGqmRbuoKPuaFOMAxTe6KIrF911bvcV+Jgkix/WMSxPG
	j4/W3EMUizHL6klbw8Tr1DspdZso/d2GbCkt3zIadxAymWuTzlF7R57w2qOXs0QdnhNzSnlXk84
	noxDi1iUL/cYjJUruCqL40/BxpEZDOv4eHQfxH3x8v9rqi8/wWl6MAXZTKx/gueFnpdjLlj2aR4
	S9wx3NrauTYF3Mq26LYCJ5tTAAOQpZfBxLna32E9y7b9gTb8LPed3fWJPmj7t85A8ryrJWDbYHC
	4wuT4F8JkshDpuWcuAaVVL/XeOa+Uf7pNZXfIj6pYH00gYLRzTREcJar4ao5AwXi43bEPIXLaaA
	OuZUYIOYSJBjqIP/8KZwAr2XfA+AY1PcTb13vlIYM9i4nFe6JHIcBUzivPLUYvdlnerlQsFtwk7
	t8dFtj+Ym3KcsFlTmVZhal+wH5Qjv5oCMWGOMK4Io54q1G6svSzPReELY1KgFuANfq4IULr6enT
	lEALtrgWzsQUipLoONQUUMz0Tg/6wC9WnVjEZwTMvfxOENyrjqVqnjbQ8YzN3v6GMHCJSBD+X0H
	BHejDYnioBD3+Bb02SzC5L4A==
X-Received: by 2002:a05:600c:4694:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bdb28ce27fmr14933375e9.24.1797673231220;
        Sat, 19 Dec 2026 01:40:31 -0800 (PST)
Received: from ?IPV6:2003:103:720:f900:c6:7cd9:c0a9:9116? (p200301030720f90000c67cd9c0a99116.dip0.t-ipconnect.de. [2003:103:720:f900:c6:7cd9:c0a9:9116])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm76786125e9.0.2026.12.19.01.40.30
        for <linux-sound@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:40:30 -0800 (PST)
Message-ID: <c82ac5c1-7758-43df-a264-3794555871af@gmail.com>
Date: Sat, 19 Dec 2026 10:40:30 +0100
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
To: linux-sound@vger.kernel.org
From: Andreas Chwala <acqua42@gmail.com>
Subject: MacBookPro11,2 / CS4208: Internal speakers have almost no bass under
 Linux
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



Hello,

I am investigating a lack of bass output on a MacBook Pro Retina 15" Mid 
2014 (MacBookPro11,2) running CachyOS Linux.
Hardware and software:

MacBookPro11,2
Cirrus Logic CS4208
Codec vendor ID: 0x10134208
Codec subsystem ID: 0x106b5e00
Intel HDA controller: 8086:8c20
PCI subsystem ID: 106b:7270
Kernel: 7.3.8-1-cachyos
snd_hda_codec_cs420x
The internal speakers work, but bass frequencies are almost inaudible. 
The same hardware produces normal bass under macOS. The problem also 
occurred under Ubuntu.
The Linux driver selects the CS4208_MBP11 fixup correctly.
Diagnostic findings:

Pin 0x12 is connected to DAC 0x03 (Speaker).
Pin 0x13 is connected to DAC 0x04 (Bass Speaker).
Both pins are enabled and powered in D0.
Both DACs are unmuted and their playback volumes are at 100%.
GPIO 0 is configured as an output and reads HIGH.
EAPD is enabled on both speaker pins.
The ALSA Bass Speaker mute control works and audibly mutes the 
corresponding output.
Both speakers reproduce 400 Hz clearly, but output falls off 
substantially at lower frequencies. Below approximately 150 Hz, the 
sound is almost inaudible.
The problem also occurs with kernel 6.18.67 LTS.
The kernel reports:
autoconfig for CS4208: line_outs=2 (0x12/0x13) type:speaker speaker_outs=0

In particular:

Is the classification of both internal speaker outputs as line_outs 
expected for this MacBook?
Is any additional initialization required for the separate bass speaker 
output?
Could there be missing vendor-specific amplifier configuration or other 
Apple-specific initialization?
Is there a way to compare the Linux initialization with the 
configuration used by Apple's macOS driver?
I would be happy to provide further diagnostic information if needed.
Thank you for your time and help.

Best regards
Andreas


