Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489949;
	b=gKLEgoHSnMBGQRUkGI7Nizs1E2ZHLqRnZB1QY/FqrOoi//x3df5ufSwzixHlrFARTZKV
	 obBy5T1SI9fTsCnLB/4vIK8H8bWKJzbu8xhSQM7Kc9/bYl5j1SUoGXPoijLcBpk2JiRZn
	 5npo0fqas7XiVC/w8ZxAZDn2ctCrA3IC0yHxXUHBLjBxPM4CZ0JvjQJycEJ0tDsK6DcD7
	 W/4Vw1ir9kZY2P2RZTs6XYRgwXrnC23ci2OiGDJ10+n6hjBEJx6gDCKtCODCfNyd0utrJ
	 T7gPfpmgQt/LSuwZfxPoofWkXGxcsl/Glwr0CCA9MsdjkkcFkZeyqebPlAzmubZpi3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
	b=XAGphwr0fmXh2Xq/EMNBwu/iL830t8NMmEHnjzVfxDzBlJvR5bomKRB2nFrGDYNZW27H
	 SdgFrLvGtuzm5PNvLgmgSmNTKTqkQPbZ90PPWpGC6Bj2mYFxuZq/wnfFPzq/QYuPCyAt+
	 zL3KlRQZWUXkWmOsjkfoauSe/JHijkZSzMsi5WYiPh1pnHw5BmPQTwDXcqZRW0Cz1IixD
	 HEklktBUT1tzc0pCtkFvrngskTYE1pFuZfRgdR3jTufM2qnN8PlYjHGC+E2hIgH/pdz66
	 orVP50+8IOCXdhldzjEXvlN5BrXCsbfEAci8pf9ZAAwhBKs0FOXVqNCid0egCbh2IKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4RVmCo0;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686F7606A321
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 686F7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4RVmCo0
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94960131b30so47852285a.0
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 22:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489948; x=1798094748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
        b=z4RVmCo0I4nhJk6ULMOIU0hgbNNZjsGiYnD8QU8/BENTGZCSt2VF3PcwhzuK/7D9DA
         R3JimaAmX+on8JsNK/OBkQgm5jH2sU2YWt7SljNcnkV+JIX37IvybiOR7COj6+ei880U
         mskfKKwdLBv6Z2YGJPLALkWtMZ8ZNlkO/wqRMbvT79KtCM+Cp9ltK51M0nvQ5/5YxvY1
         kMbluyAxUksqmGzwmOLutE/GENWCltjD2mc5PJ3strZECSee6PldArLgZTQ7TqSRl3M2
         Zg/+U26s0DpqBOeffMqCgrBM24xaMGmGDJlLDdc4ryxm0X10EKbwyKQD4z9i1EfUmMvX
         esvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489948; x=1798094748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71s4ZEr3PPZKE/Q0B1sHfXtTDKyXqnMAGjYlK5etmck=;
        b=tGBiz8fd1nDLrySCgJUTIpRdAvF+7NelNlpaPP1Uwu9QAPfMdic5LnODADMk0MTRO6
         vpi0sn0J0aYEqvO5ZrE1K7f7npZu9bhyYUYd6ppPrdfpknmOVFW/IQTEpsFRcMJHQm0f
         hBLBOwW0KMgxGsqGSZWhkwS/CVBqtFYGeMr01NMfu5ABvsJCV3OSw9tGeymPXhN3u6eb
         AA9HjWjztOr+7TjC3iopOSnKg0Y5wrko4N9pDKqMVcjQwpC5INXpqpl3Ei68GwT9F93/
         XyRkO3/Ts/DVOL3F7CHeWbRSkLVteaCD9vAk2QeZNy1RsTciHKUVhS+gP9dqfWKmXX+n
         5QUA==
X-Forwarded-Encrypted: i=1; AL+hErE+OIsv9p9GwDw7g+njSD0jFTTLQsEozWW03L3r5p0mk0iF9YVogyUtjFlK64JB9GzUZ1nOaiht/Zgllg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMfEnaD2Sh5sWViDLvCjyTnGff9ltYsWHEdrJsxGD6UqZTOwTn
	d9+EInvestaOSz/14POccjjLmcc8JulryLYzVgmWP0W5tgvAIAjJI2uk
X-Gm-Gg: AZFdTZeU3b++k1QS2hAcob085XR7fB94mWtNIo3m2XQmGMQzG4KaurWs+0aX1jm9qh/
	uvU5n2uzlX65JyZG02w61/ibuXdVXwbE3cuXsZWfp5kKFBGkEG8eQo7inubr5/sFQ1H9LohBPR1
	IW1vJc9sry6KD915RrLTCjHWJNO7CanaI9oHihfISGaOP4FQH3mbd2yEvaJHdDiGIQfX80kEfzL
	e4tQo3bMByPaVBME0WnoQpDSk/Y2K6b+i9bFrhWd5fCVEEz1dLnz734aRlhCr3giZ6aaOFC3LTr
	0I9LE0xjs7E4BdVWFMgJQe2eCV4yW13a5mtM6ZD/xViCxbISNSc0zmlBhJzxWf/i/qzEeFmzEW4
	1OcwTFvlsEAFuAaxppCaO7Vs/fcLeLJRjDe3Emroie4BX3GWDXF1TPn5pEy0DrZ/Dm8ZNnWeSGJ
	XbMFFhnVbjqXuQviJ6tlXa119jtR6XlZAUkQVjusVonORfU0sNjHqdG2VwZlmTcSlq57nRg4Zes
	oqj+YFaYvbmWMRvSDIZYaW7nbGoX/KoW8peMKy2KnOIdgXxb3E58F1N/w2SUoXhb27Oe1xH55jX
	gZRQteB/C6IV2VNNIykmhb4cGRHQ71GLhJNQj38KmcOjIB/Mgjw+hr2wKwoCT+fR0xdg4DzXIFz
	HoGPqdGo=
X-Received: by 2002:a05:620a:318b:b0:94a:cd97:52d9 with SMTP id af79cd13be357-94f10e62e33mr135138485a.27.1797489948332;
        Wed, 16 Dec 2026 22:45:48 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm349644585a.43.2026.12.16.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:48 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: qcom: fix DisplayPort audio startup on Q6AFE
Date: Thu, 17 Dec 2026 11:45:36 +0500
Message-ID: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On a Xiaomi Pad 6 (SM8250), starting DisplayPort playback fails with

    qcom-q6afe: AFE enable for port 0x6020 failed -110

The AFE needs the DP audio clock before it can start. The codec
enables that clock in prepare, after the CPU DAI has already tried
to start the port.

Moving the AFE start to trigger alone worked with a large buffer.
With a 960-frame period and a 3840-frame buffer, q6asm ran first
and the AFE start timed out. Patch 1 puts the backend first so
patch 2 can move the port start to trigger.

Tested on the tablet with a 7.3.8-based kernel. Patch 1 was carried
back to the older link parser there, with the same check. 150 playback
cycles passed, S16_LE and S32_LE, 100 of them with a 960-frame period,
a 3840-frame buffer and mmap. Ten probes with the display off passed
without starting the port. Toggling the DP route mid-stream left the
port working, 30 of 30 starts afterwards. Speaker playback through
the same DSP passed 20 of 20.

Turning the display off during playback is a separate problem.
The DSP can still reject the first start after the link comes back.
With PipeWire the stream recovered on its retry in 3 of 3 runs.

Discussion:
https://lore.kernel.org/r/20261005161824.36445-1-jean-francois.bobier@laposte.net
https://lore.kernel.org/r/42emyzl5p3kpvq7e3b7npaaghl62r4skrpdflszk7v3jagexal@6jdg6h27eofw
