Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323031;
	b=EujtLSO30VP7G7h5rCVcDmsFDbE3CFMhYhn5tDxEwNqGzSw3+G7Z5JbXZ1bCK7yax5pU
	 rbxh49qcn0PVBOmGGQfoXQuKVF70pd0yHiXpHiot3C2eQtec30Vs2dMnZOOXxtDtEzJ1V
	 2dL2VWcZ9cPpcSR+t1S6xI99VRVFOA9wkkoSLShGX7emNmOfE0nYYFZrF+X7Ef+3AiiM4
	 gMjZN7xgtaUWbRbOI/zvN4JCMNac+63z0Tuwvd+DNfV3eBZvi1fZuZ/TiWiQOgH0u2eTw
	 76V0luUXZJEJ/w5v9yV+FD2V4YM4DSZ11oAvgjqFgyoGEIzpt6tGsoxFBb1vU+eglJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=jp7MKqG/GPIXa46NxuddzHlVu0CCceFPuhe+a3VbbSzWsN61AXMjXu3bbEMh4SIGl7GO
	 +FJrOrdF0wb77a2QSuA7UfGIPtNwVTpn7bOvxBp3Ba8WCJPsMwf7gK7M//qIUr+dRvde9
	 T4w/MVm6A9Zw3IXBad0fntDDuoxt+n73s+UKh9CEqKEg+H0SktLJvNcEcRQyAlBXBKZyu
	 8Lx/x2fhPF0SA7pD7t3+7MobMK8DLFhM9sriac++oXOn/RA6XUZbU9KnywltlHt5BkV84
	 tBCEjyNtyrPXnx6su5+4B68/KbQsWr3EynW5+7XX4IThLd1xqZ5tnERVvVrVwG1FbGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1f2aCFo;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009F3606A333
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009F3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1f2aCFo
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso116915eec.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323030; x=1796927830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=Y1f2aCFoDtpXHJPt+qHd5d8/R7Y9SyvwA2QK5rXw++kqcZeNghgwjrnL09S1kwiXnS
         g4cfTR7wYVouU3am+D5mxRAUfjsOkR45SyqggB6VXZ0Xdj+uCL70rYxSfBTcvKyk57eM
         OqkP0qffdqic4H3zIL2AYjeu82pnlxpg4uisH8jQQciHZsH0YvRdSi5J6w5PYYpNUuyV
         jzx/0C9dLKtlR6hiNGxyOGYtuTsv3OBrEgjA6NDZnGHapWRdaf17WfXpjTwUYvs5JoWw
         4elnK+Wup60DnYwYOhGzrn7iJp7rRG1SPPiHlb63OHnYPsOA9TypeL/T+amj4ejbyoOR
         ez6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323030; x=1796927830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=AnLMOsqF/mUwMB7ZxOoOPbsFhfOS8udUtvuHDb8KA6kf/ZFjDZbFtfVfZ1mHu4N92k
         gFcqe2phPP1NX2bDdviqFbKe1WWvJEax+OjZzja2RYJ5RGm4yHBJtWAUxnMKjPXyH6EL
         erbbiyKxnAxQ3sIOkn/dXGL2xp/c7fqqDlUHa58ilLn9SM0qgGzAOUCSTraOgOmuGD+R
         j2DbPJk4yeOf4V9xlaw+2QNTVlwpUQ1K+vCqFbQ1oHZ5S7k55a8bqX3dPHrJq5iFUSK3
         hwrBnqZyaP7/4wyio/ZpnfkWmxvJvC+JkMTtCkenZdyu8K8f0aUhaBCs48lQun/YGbij
         22eg==
X-Forwarded-Encrypted: i=1; AL+hErHXYlhd+6N+GTWaUaL3lakWIOZ0rHlX/G6VCel/148d/xgvI3Bqa96bt8UZhjQQdvdTKL9VFuZCrjhiYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fvYbFzEEfT8ZdonT1OLe2WXuK6uZijfK6vM6S9SCAHUO+H8Ms
	+trhdN4GJz5bmlBnVoInc98ao9agHzzow0+kfDcVky9Y4jxNXbruJwZx
X-Gm-Gg: AZFdTZfImzYB2D3STG2uXDiaL6B/GGMfJN8KJgcahq1KGw1S9v8yl1dCZHLSAQ0I2FY
	0Jk2grTNoo7YTW+ZDBCPblH3rwm7K0CmlWh5Vh7xdUQfQ4hfZ0tSqKvlBwPOwHIPGrGh2e49v48
	BQQeT7pxv2u2hz9rMhYNtqSuo0Jz40vliUa1bavM+eowT6kTX/ykniv4AsUV1phZHhM8JROaQnb
	yVjwQPnZLFgNxkR7akgjoCorkL/cdAqfKcpqdF+DmCkMAVR0klZzI5Fq8h/iXoJToZDbdg640Il
	Hl0IewNTyXqrEg4EMA0+kU14wwflo6lEhqIMBjpzybQmB2XgKuxTWoWUW2TVQwpClKFRv2iEgf1
	sampU7pi+QvHRQ5uZMhGIoJUBQbI2xUoSEhuzTjWKofzTbK8zvDho1plXwDHm+uOS8+t4F/cYxY
	rNwwmnkWtBHP4PdTmRm73OuLZlGAGr0c8kv7mxr4EXZ6mkAKjLsixaz3s6lzgJxKqhXhRrsKPGR
	l5DLogUMINDIGImq/eZKN/iXRNCXLEtsMZH3y8I2VIBowFp4XvQC8ElLQpaXpmOfACmAWQJCbUD
	UGM5ERvl6BqXGB0FV2xOunjRAdEbhnTfapsY7xRCsXMB0f/7D6N1zDZUBxjASJ3zEwKVRFnWPQ=
	=
X-Received: by 2002:a05:7301:c00f:b0:387:7d6:a91e with SMTP id 5a478bee46e88-38707d6aaecmr15925823eec.6.1796323029975;
        Thu, 03 Dec 2026 10:37:09 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm90732628eec.0.2026.12.03.10.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:37:09 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: hda: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:36:47 +0000
Message-ID: <20261203183647.6140-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87a4mnwto7.wl-tiwai@suse.de>
References: <87a4mnwto7.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
