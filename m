Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322928;
	b=h749YF8bK/36JBx6FUzb9XifHX0VbNgaWPG1/xsQf8n8Trv0iONiEz6ny+hUWblZ6UbG
	 7Z332njAUz+6Nns38m038sL9tFZxv+FIbQVrFyqylgElcwX7lhRwZpjvc6yuArFnh2MKq
	 6AMpjPcyJaNg4m8W/g2aIJfkuB2JnqKefxYzQZFAGbxz8vYieEJcY+eIQJU8oQ3Xbeawm
	 aAx82kQcFMy18VRXKj7WKBKl0ANTb/pF8LTE2vjh6yppHAcqB+8/jhraf7R6aEUi7eXmr
	 /AFyhFBfxWQr3QacqdOVSQJO1fMW5/gjvGX0iKdcXm4OrAaVMNfFuz1yB31Ied4cTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=Jud3xUBtbKmQs8TzZxGx0fEBn4hd2AjSUP9Xd8Y+9Vc=;
	b=wM7PMBaYZ94a6FusyFgI4jsGNaDHpTNV1xLWzTCZTH76n56csTl590zVAzAjryaTUEV7
	 EtiUYsW1cTsY0Km+6Vk1Ei3nSMklshUJ/vMYB86Cb/Gbl7lkcCcXRwI7Vf3rZyvN7TnUZ
	 IVV02Sm9zP213WDz1QJn0HO6K8TxIyRRJokWGB5jcJKIGgYZaLSVW3aC2u6gfuiNg8Tes
	 F3JH4uaxlUaPlHch2Kxw6yLdpQBNpbYUmnWzOCUnplPtsQpSYmZOxLFf1aTM6ZXM/uOgs
	 0pGUiiPYyMWZd2LRY0dlNGe3mub5vqL1bP7Pm8VBkTcDq6Ibfsyx5pe1VHXkCI8qiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFKRWwnh;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E9AE606A31F
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 22:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E9AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFKRWwnh
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38abd922fc3so6510161eec.0
        for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 14:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798322927; x=1798927727; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jud3xUBtbKmQs8TzZxGx0fEBn4hd2AjSUP9Xd8Y+9Vc=;
        b=aFKRWwnhbqmQO2I7h+2S7FNjSUyT67KTeGg9hK5RhD9St9pmgHgvKOxyB35OtEPqck
         oIJPEY0kCsCsUTdiz0qzS4kPomaNNox4ZfKVm/9EPSFZS9zSYMy70kpAvYfNHN6sH22A
         KS4f4HH8H7ucFy4WsDlC3FrzXbPCFD9otABUtL2j4T4U/FkeT/4dsTO/lR107rVe5zBi
         1tj1y1xDwsvX0Mvslk9d+r04D1gZrlPeRsijkaWim9xBtQMnQcbmIDIunz2+piW3riLL
         78TFeJ/gjb0ROo/jIn49/Yow4mIIkMlh23VJLAdLNyOj3Jx1dwPRticf+Dx4T9p82+Rb
         tRrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798322927; x=1798927727;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Jud3xUBtbKmQs8TzZxGx0fEBn4hd2AjSUP9Xd8Y+9Vc=;
        b=M5VFhV73eV/faXCmu20HgWCLGBsBdPHzpXVDirt2gUt9CaGqY/plcs7MVqp1qdqvJR
         Uuq0JMgLIs7oXmTSg+bHCJX9GqESFpOUN0AqyqfgoF9krqR+TzaRgl24z4adZGbN9cu6
         SeOM9/PNzv8cxkvkusDbyRPTTsFOKi1hKAv0ZiqFJqRVOmt77OhH+9zBRYX2qh58RWDT
         pcrCgXXuZtY7A69u88kXhfBcZyeE19Ib7nWqATmY3ER6lJ61CeJFNxlb2iDHoiRMPml7
         acbhb4Z8dWOnuAMcOArNZQMc9d8Zh0gp6xeTOatki64HUBAOhari2n8ZkkHWIMrr+axP
         fCqA==
X-Forwarded-Encrypted: i=1; AL+hErHO+KVLrmiZOeWiH/2sDrMBFUuKQMBPoIVGwHIzH6DXE42IP/Tg3iK0kr6J7HZBvpjt/DQnLuwmqD7b/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3I21RUyPe7+My4Gizf9yG+x7xFw8l1zEhJlTAC1ph5Eb55Fu5
	le75duPUigBTLXSyocVMo0FGMcc82cLxyWFIuJtMy7sNrEwuW9mGOSeq
X-Gm-Gg: AZFdTZe+UtwLAXjGcyEUDVvxzHy/mAvApA01Y0/HhDNeMNq4dQtSmv6grbR4NuRImN1
	kfr2ZszYWNeyWehvcFG50JiyyALaw5l0bIg3NVIBx2xzipKaj9lAnkH32nwfKn7IckjgNpLrmcz
	InVmAti5S3+LXLJOLI7Wn2gHqr7hv1xlgm8xLoNKsvUsVcW5wrWfv0Ww8KaZ5p8Ixl4L8jFqKrv
	cxFvgziMOcWhqB/EtzPDSXYxareNFMAbRI/KrwJ5b033gvtYpce8RqyrBUmw80S5vQxPg86v1QO
	PGCgm+OGCTw3dJeM8qV6JVTh+1r4P+IknEwYJE4FDDP/KMY8IKj6YXlhENE2paATRu0+6O242Ii
	GMBx9orry4qWbKA22+MYZ28+EuAzuDcMGTH0ieVMQWN3jkc0wdYESxkKPbPFeoJdTlLLC25e7VS
	E7XeGoQ7YbO4FdLGMc5U/6/1pN8j6fhgTl3z6b9+1fddGJg0KcV8gSfZtjPaqtssmmV/J7WxKop
	S7rrQlTg8h1X94rExQz8oQTMFzJAUzUFETkDgpwNcKpetvsdBad8lmwRfEBoGMrSovnjAY/VcE/
	j6/XANcEITI5u9MFQPbfLczO+sVE1m1tGwYi1GvjMVJ13mUTuvkKUXmJyHMOKjAeRas7GW/6ES6
	i4NezeO/k/RRTVQ==
X-Received: by 2002:a05:7300:7481:b0:361:167c:2364 with SMTP id 5a478bee46e88-38b2783baeamr28189156eec.8.1798322927293;
        Sat, 26 Dec 2026 14:08:47 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm32852976eec.5.2026.12.26.14.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:08:46 -0800 (PST)
Date: Sat, 26 Dec 2026 14:08:46 -0800
Message-ID: <bddd0da20b95758856e52aef12801b76@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: broonie@kernel.org,
	linux-sound@vger.kernel.org,
	Markus.Elfring@web.de,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	cezary.rojewski@intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	jekhor@gmail.com,
	oder_chiou@realtek.com,
	linusw@kernel.org,
	brgl@kernel.org,
	linux-gpio@vger.kernel.org
Subject: Re: [PATCH v20 00/12] ASoC: Yoga Book headset buttons and GPIO handling
In-Reply-To: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
References: <20261226215405.1641970-1-mauriziocasciano7@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Maurizio,

On Sat, Dec 26, 2026 at 10:53:52PM +0100, Maurizio Casciano wrote:
> The Lenovo Yoga Book YB1-X91F/L uses the RT5677 microphone bias
> supply for TS3A227E headset buttons. This series restores button
> detection after a headset swap during suspend and restores the
> amplifier GPIOs after a codec reset.
...
> Sashiko flagged the v19 issues. I used OpenAI Codex for analysis,
> code changes, test harnesses and patch descriptions. I repeated
> both functional reviews using review-prompts after correcting a
> retry reservation lost during settling in an earlier local draft.

Please stop posting new versions. Sending 20 revisions in four days by
bouncing patches back and forth between Codex and Sashiko, with zero
feedback from the ASoC maintainers, is spamming the mailing lists and
wasting reviewers' time.

Worse, blindly patching every bot complaint has ballooned a small
headset fix into a 12-patch mess that adds new ALSA/ASoC core locking
and APIs for a single board, turns ts3a227e into an over-engineered
state machine, shoves Yoga Book DMI quirks into the generic rt5677
codec driver, and rewrites rt5677 DSP/VAD and legacy SST code that you
can not even test on hardware. None of that is going to get merged in
this form.

Do not send a v21 right now. Step back, drop the speculative
fault-recovery machinery and untested DSP/SST rewrites, split the
independent fixes like rt5677 error propagation and GPIO resume restore
into small separate patches, and wait for Mark and the ASoC maintainers
to weigh in on the basic design first.

Thanks.

-- 
Dmitry
