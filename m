Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614059;
	b=PDh48dL3fyMSSSzj677EsTo2npKGBmPWaq8S5WptJ6aaY+0vk0Fu9tz2BYtacu8ksuh4
	 st91Piqef4P41UUckiyQ5dWYcWNvU/7DmHtpTmdtqKyog2UskJTsIKWOephkR9u5PE92i
	 dJxLXfRB/358aLmYfejcKaJnxz8Pe49VJoSLaCJ58Ys7qJ5EFsbwUfW+Fq15eZdMebJ5j
	 WNQuITr83Mzxw4WOBbdU5ad5fdyKcw14k+Pq2b7SdFs8zgf0wlTh1MroMUBr2j522hWGI
	 povFPT+MJKqsQF7RN8skY8dsbBAv/9Fs2JxGNounKpj2z+Jz299RQR0mijNCSKscULg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
	b=orD+qU8sW4UJvkgNkbLgnfodhaXxF24T/Vkla9CUHgV/fbvZ43gBy1Zkwx094SBk7hXj
	 7J74Wxgsx9OOIciMjf3eBGI+yTXxNDEzlr2xOjW8Yery1f9O6ZTC22UE615voqYVuei/t
	 x8K1qRXlLIGaUr6mTxFBeW/Y/r+qPXBhPyvszhI4w31b27XTNICrYqeMHcI3b71hXlnUJ
	 FyAgSFvmhii7Z3p7+RPMOdivdco0+tUkn8kYKzW2N2TASgsOjFsi5VnM2Uf3dsaF8ADkP
	 IJjmd5LKCmSh++AIcu0/eOm8GvfMUcnTC6aaQ7csm1qOnhpgcDr+HbHKec676UK9L7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBMDPV5w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE0E606A688
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 17:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE0E606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBMDPV5w
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so13080471fa.1
        for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614057; cv=none;
        d=google.com; s=arc-20260327;
        b=Mn5O3wuLp+JsqS8LJ1xYxRcjPU3BclsfLw0G07Y4vh8BwGplFQwky+2MmcBIoDR89c
         01xPDx5RzDcyZjWuaUmjAXXhAs+qhgGEpr1eP83pLKe+RpUcNPFtm1eqgvEVIAG6Qy44
         BzfOm3HhgOMF0Om/IyAKNlhjs7vxJHK6H45Twp/Q8gFN4xMHWjLHnB69V/C0s+78RUNi
         qWmjShTZRPlMpvFaM7tPcS8+6qlbbOdm3PACbztF3yX9iFZjzcmw/rPnmga4hJvZvaqW
         JoQFVUB2fcZqmdDMvFQ3DAQTtSYoy9/kzDyDhETQr+T5d7asLSTlTAWmmml0ZJ995MEb
         mghA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
        fh=ro0rf+XO0fyjy9U8BDYFeH2u7mH9CXEh9SXwbHiGRt8=;
        b=jNg1WfLuml3AZd/pPnrbHslxonjpQNsn/AmKP5VT01rnoDXotRWtS4DwihB9wfHEsS
         AxQMz7+1Wdw+KocteVyuEnN6k9s/Vs39Tgt6/GCHNfoU5YS+rLUntydS+YCJJkKJ8/a7
         MKTGbZBqmUcctsB6QQfO8PiqHQJVslw5kwXig3Zu/6OdyxdDdNfWqVK3FlGyID9T2Ni1
         XTLyrQjC5Im+SDI3I36oaFMGYruEM83kXdadrENPAoxGKSUTM+yg7iC54RksP6mAye0C
         23w+360fsQ1Hkfa4Co0+lrGWBotSXm2G48iwqOBLjSwlxKBqo+QH9DRxQTkpW66tDchF
         y3Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614057; x=1798218857; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
        b=EBMDPV5w0Vn1ub3UedCb2liV3Ciq8XMx47OTPHlP1ESzoRx8Ts7iqrjcS7IIP0aqOO
         yoCfN6c4E7RbcKDl7BxKwOawVZWVDgyieEtqhDrWgFjHxaFqXKHhniMIn27ar0up00kA
         r22aYDcuxVlKonQQvkUtwANrTszTVuTH9o5Q++VJKSvnBh5WaQ0bYpyhD6MATTrAfHx9
         pc4wcwJNv+lWE91ILl2bxxsV0ZnOlGhRQ4+k303ONsP1aCdA020yx03DmnwZWh+ry3x2
         wH5vcGb8+yWjiOiko2CRJsLHWbcHeoC96gJnyPc8Gb9QRn14v+PZ0RLjd/AuaAOuEwBB
         iYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614057; x=1798218857;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
        b=tQH6iYPfYG7JMiCiud4a7tgR5VGuRqkY9nmwFi1jM9hrJmwgalt0++oZ+8VK+rgMGu
         d4toEZM98AbXOTJlC744oyS3+te8NTMVqwFWhzo07Qu0SCuvnXM9Z7lbpRgQQ4/STYWn
         c9waN1SD2la/EspL1zW+kcABGMOWV1N1nqo3iO3HOlcuIRtgcDle1n12dcp9BZu18SO5
         xU3Qyke95iyO3bp5yUUNUqYKT9UBzeDefarMVcXrhUA68WNtpdmGfpz9Pkwonqf45j5K
         842++/MuSzqh4PSXg+ZQLDlR9MeAi7gakR/zg8nwNdC7BBsQ10DGb04GEVyQNFYndezT
         jvOQ==
X-Gm-Message-State: AB4q+uG+riNPfh6hV0as2q5u72XhYRmrF+tQataw45EW0x/pwL37eHvs
	wGDyW+o/ectsrnd0lLa3hPA2Wx0OV+E3u9PsbW1gRRuJyOWH4p4hY6+dX8LXTv+7VympmUXS6P0
	f6Mpnwr2Y1zoLqfq3t5kSSVtIrQ6PXUWODeod
X-Gm-Gg: AZFdTZefd+VAoO4XfzHAxw6kZnxUVgaP+yOm2PDSo2bm74V4V8Nx/GmI4wPI1bN8afZ
	5PoVbcFw/H+ojY5qUekCeh1lA+37sSzMYYZvWe2vn7gJ8Y0HOW01TcCiDlhYIj7d/mQFJgrUTbw
	qF0KD7PcdPiEzGb8EVOzT9xu9mQYrWoo4NF5gquvIRSyIieFEBCi2OkRYezzskKF4CaeoKdOvez
	yQ29lJzEgL/JxfkfobGTEStkys/uXWzRNpVQEQokq9Tc9tv76cC1w6vbWgu7T/PZ4DB7UK2nanR
	JRx8Tt8GWsRryWd1lAU8pSh1EO1s87yxu0lFOMT5nKzfnusnHPF0Nm3+5d5vkaudGfhqIVTCBFX
	IevlZSmy8H8iP1vnbEN5bXlACs4Xtn0ifrenVzfene1TrmrXJNWDLY59N
X-Received: by 2002:a05:6512:3b94:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c55ac76153mr1531824e87.1.1797614057219; Fri, 18 Dec 2026
 09:14:17 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dragan arsic <draganarsic1999012@gmail.com>
Date: Fri, 18 Dec 2026 18:14:06 +0100
X-Gm-Features: Aa3M54p5gw7wXAgUAbyq8sHzKHmbfww-s7oPMwvClcTZ8ycyZnW2EZSZtRnpfvo
Message-ID: <CAPMshkBSYPMRVuTfXvMwi5dFrKsBOKK5XbSPjbU4QVzTC47G6g@mail.gmail.com>
Subject: [PATCH 6.18/6.12/6.6] Backport request: ASoC: amd: yc: Add DMI quirk
 for MSI Bravo 15 C7VE
To: stable@vger.kernel.org
Cc: linux-sound@vger.kernel.org, broonie@kernel.org
Content-Type: text/plain; charset="UTF-8"

Greetings

Please consider backporting the following upstream commit to the 6.18.y,
6.12.y, and 6.6.y LTS branches:

0e60d9661664 ("ASoC: amd: yc: Add DMI quirk for MSI Bravo 15 C7VE")

It adds a 7-line DMI quirk to yc_acp_quirk_table in
sound/soc/amd/yc/acp6x-mach.c to enable the internal DMIC on the
MSI Bravo 15 C7VE. I tested this exact change on Linux 6.12.122 on an
MSI Bravo 15 C7VE (MS-158N) and confirmed the internal microphone works
cleanly with ALSA UCM2 and PipeWire.

Regards
