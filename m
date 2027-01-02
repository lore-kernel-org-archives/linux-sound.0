Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798857753;
	b=p5ByO5D4A9Ts5rRyw0F3aMm+paOMbEPHrwd1Iw8KHXMSdhlMgYhOOddgPblCFohlD7IT
	 rQmsluCoCy+dARZ6dQczvRR+9wBi/WWwsDU0vKE5E0i1fm+6AchINTWJLf/T1Gd6WZXC0
	 53SDQqP3hl94yfL9I9mITboACYPPaGYmBQPciqSqip9KBIY/fOIh2cz1PhYBCkPy9crB2
	 toLpwgTv93rdL1XWdl0AUmzjtZ62HUGpf8Ph2Q0defk46sKJIZ3trD9SUF8eakKEUxd4Y
	 rEgdfFET2xgJyPXipassdKGleyS6g3gx6ZyQkrCXPV+piDz3DCIHN5fHR4ZqICe9GFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798857753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
	b=fY0uGtUBaW6mIebOdGFH4Md2Kr5aqZhnNxyZoxELrNidR/GfPdtmopvVIg3XhGJYoUp4
	 iamkLmiy5vybIdXX1rCb84Mc3cHGEGqAQEwnLSDvuopcAzUCI2BAqoS3vOgExtafWLy2p
	 iLfqa3PvSXSlebTtrj1/Qzn8QVahAGM68Sd1AmmamwpMjNWn3DJeFG3FEZKRTvAbhNXDN
	 b12yqPvipaqmcdD4bNpsP4rh2woigC6AQoiUj/eWwaSWmfMxQKxLrF8W/Z2L4s5uaaRvR
	 fQwsJzbnFL1S61vmwNJ0B9kN6AtcDbJAU1izDvgTQxYy05PtDMvl4PduMFt9XN9NmLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzXOc8Xf;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D38E606A683
	for <linux-sound@vger.kernel.org>; Sat,  2 Jan 2027 02:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D38E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QzXOc8Xf
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-924a08243a5so60523196d6.1
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 18:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798857752; x=1799462552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
        b=QzXOc8Xf5tCgKcUxpU9gHoO15qt3hk62wYwZihI1J6JwKo7vNQf51uGTVVNE2zVQ0j
         LJNpq0L3dyOAAWV0XKDg6W7ZnqkWl7uiDn94sU1P+nRz9iKpgO8Fdr7BHG5r4KkMHqhi
         pYVDNLPhKAzR38iIFgUHdGdDC495zzzJEoSuovUbDTKF4llgfjbs7C2+1rp8bthW60Xq
         ckuxrlDtOB85rLez6FPLic6s97yGeafBb8APYGe/ao3++PJ/zBRuXtMHe7RXxyioBGAq
         69LHq4ZnV8epMQz/r1mj3wnZKmvlT31yv8x/S8YRoFCFkoHSRgPpd4PhMNMwzlkcfOgc
         OgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798857752; x=1799462552;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ki1w49ZupLuQHbVP0X15q93YbERN0M+7bNPTWB0qAjY=;
        b=kEVOAg8TYFigO6zJQ9yaelyI7GwGrTsUDuSeoCtV9YXww9sV4kiZCnVr7CZt7XQEvl
         fy3STpauq+DoSVGGQetSz5cDuq1mLCwmwk5xFXpg5Naz6sDjBTB4Z7+gssWUKY94CEUo
         8DGgaTNS13FWBRIqds44N0wIxpw1LLOZCERxpOI6hAn0bHFwfcgNqTWVzfjgzXxo+sHk
         4ySG24oUgjtHRa8XNc9a2NnT6YoEw4Lhmny2Xe2F4ouBKms02ts/XJvAsDnp9sZUSLUy
         bvL3nzyf0i9PbOgmfHd454XwmV79mHsdQ2bjiFkEGZ2/NzgUCNu0t3HgMhV17L/Hf4zA
         eySw==
X-Forwarded-Encrypted: i=1; AL+hErG/mFwS82MY3K8e8ZJmiuKJlaSD4U6wYHY8B2i+p4QMHH7x9W/0ocT9NA9VERuau4Yq8qtSRFE6TUxysw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFn7AKgOJ1IR52sdkE4+LjRSMk5HRfi4RHeephIfU70SXLXWFG7
	UqpbS3dEtC3Rt4xZROM4aorwDQ9sqeNJ6t9cpWt+uUJSQ5JLRrQlX/LO
X-Gm-Gg: AZFdTZdBKfJPs0gelWjUZIICa5fWx5p8DDZ7P+o/FH06G81bm5miSeHOSvBaJ4e8daE
	pH5vzVSfdGKTJWTsVQZGkiMdOj8Pq5GHgxW+K+nUFrKRCesz2evJcPSorYXraxmWznZzA+856uX
	mBe9mMowTd+0wfp/ohQqelQRLtKR3lc5YpQpaa5eiP4jtwydGQ6rjcTwpLVeVX0h6/1rFfYBcKZ
	o1bRJAAa9ofhpRRs0YGtFIMxX1mF8uG23ActadacZiH6LecVgbkKhM9RZd/P6NgOHRXF3+TyQ1Z
	37gRWO0OP34l6Djpe1sIiAHSNbTCq+inkkYFksTzxFKpe3sh8BcHQyfpbYTplV6K1CEeBKI+9N2
	Jsf0T7ALdT+/DzY7EIGgPMJaEwKtj3gdFsoxWNbhGedK04La2R7ck1NOTOi/KGWwXGijXJxcbYF
	16H+5JkuCGLhyvxELpSi81Qbw0f+9BBWi13ZVnVVgsGC9HuoZfGGXOhZJ5B3IAE0EjOV8n9W30i
	RXxICp3wsMvOYl5RpPn+1Pmt3rDUj7h7IBKEH2aSpwgyAW2vD9sZyDMeXJYsWelOahrs4Ng1pGb
	H6MkhnJGm3vuotAUPhniGBlS9z4sFAzCYjFyLTOW6g==
X-Received: by 2002:a05:6214:440d:b0:924:8508:be86 with SMTP id 6a1803df08f44-9249fc2d445mr564789576d6.6.1798857752271;
        Fri, 01 Jan 2027 18:42:32 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4706csm340847196d6.42.2027.01.01.18.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 18:42:31 -0800 (PST)
Message-ID: <6b386417.1800fd7e.2efff7.7dff@mx.google.com>
Date: Fri, 01 Jan 2027 21:42:20 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] ALSA: aloop: Constrain the period to the tick of a global timer
In-Reply-To: <sashiko-outbox-295133@kernel.org>
References: <20270101205639-aloop-period-9a6685ce811f-0@mail.gmail.com> <20270101205639-aloop-period-9a6685ce811f-2@mail.gmail.com> <sashiko-outbox-295133@kernel.org>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this [usecs, usecs + 1] period-time window reject previously working
> configurations on 32-bit kernels?

Yes. I ran your example on i386 kernels under KVM, 65536 frames at exactly
44100 Hz:

  timer resolution   unpatched   this series   with the 64-bit change
  1486057984 ns      works       -EINVAL       -EINVAL
  1486077097 ns      xruns       xruns         works

The cause is the rounding in snd_pcm_timer_resolution_change() that you
found in patch 1. The last column has the patch for it that I announced
there, which calculates the period time in 64 bits. The exact value then
works, and v2 will have that patch in front of this one.

I have to correct my answer on patch 1, though. I wrote that the case of a
program passing the low 32-bit value is gone with 64-bit arithmetic. It is
not: such a program works today and stops working, as the first row shows.
That also goes for common periods, such as 512 frames at 44100 Hz, where
it gets xruns. I don't know of a program that does this, and the value it
would have to pass is a rounding error, so I would still fix the
arithmetic.

Takashi, Jaroslav, if you would rather not change that value on 32-bit,
snd-aloop could accept a small difference instead. I will wait for your
comments before I send v2.

Chase
