Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129206;
	b=I6YwqYV1Sa6Rd/rBPLU2zNbAHFt0zRcOCPCw93qKa0A3VfCp4DKmCmRdaSsOonWK8qVE
	 TCFNMpnVQ/qUWM+OjmvJFJfeo28+dMcE58Id0ZWn27atfZC68ORWJ8Vbzjzhq0Yc5bNLM
	 NasETIyXBqDuydpoh6ot879upmvRlCR3RBMjxyWGZ/cuOsR14IJBOdTlYVVeSYEnPoq5d
	 6OjgcKqWnIm4W5Ol5HqsaV7N097oQg0u7pjU5RQ6Q0X5UlPhsD5hNfIS+0Dbiyl2FsftR
	 vbslMX1Q2Rjdid/5afnnQ8+J+W8E5k22yZN9yv04lRIXOP9fEHErS0G3lwPRLQgNgDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=o+Y/DwwV1uOld+sdc34SvkHRUsLGDiy+l35vtzUxUVQ7UaCmmDfkFYHmBx3IITICmzjM
	 MuskbmzbWZHhw+RqGC8Uc9bKe+ffvecl2MWNRhpqUQKp8zLmEZukw0Kk/Zhw2adlqhh5L
	 kW6gYZ06sMDqBNEgX1V+d4M15LVGEUpvT8jpLPGfkpVrAMLfy9PNIteVvzif+cJprdfQS
	 ULvHwdEj4CpXnP5oJDU5q2kSemRDR2UH0pZ+UfSLZB2rBmOwa1kZVyccFBaj36HYYbgJR
	 sWlPsViP8kGfS+DMRfgXYuMCvsn/C+rztDr/8A6PO5Xq0jOm4uTIAjMkPwpVCuqQoQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFcpSWKo;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BB1606A69E
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 12:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BB1606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFcpSWKo
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso2408449c88.0
        for <linux-sound@vger.kernel.org>; Tue, 01 Dec 2026 04:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129191; x=1796733991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=gFcpSWKowiG4dlbm/VCx9xEqGam6j6I5LEHdLwSQgZsj4JfNeZEw+bQ8kUgBBSnl+x
         3nwjJbeN5dVR035OQhCtb32g1b17+OZg6+Z1CTWcQ/6qX+H9nStZVOJwcv3ytsfVGx5D
         A+i9ewVKUsFDB3dqRQ2ip+uaAwm9RR0z3j0lK9pAVvwcmhUnNG0oskxRiZIx/PCJuRW/
         JiCj55/94fQTW3nE4rtPyKVmFDC9cyDnRJ8kYgMUFgNJoJMbWfDPWZ0N+rLPAD56SFX2
         mviZVyMpIPnHDjZi35c+m9He1csh7GDPKZVmHp/zRX3ah6fBXFytiMBQ9wUV/BVjGTSI
         4scA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129191; x=1796733991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=pmdHFZWHWVGtzgzDAONaxo7xmkxo62ZWr8TdXeo/vy2bPcWF1sqsXjSp1AfmZ6+3z1
         6VdH6xBGUoW00h2UqIfRClmVGE9LjfOba1RIfnosQ8CkjjsOZRDgUwihpDhJGb06xukL
         3dQ5BC/FrpgORukQ3Z3xCCBMlC1PvdedrfBUzWYZEsT04xUNH6z22TmjNaZhOrlxYzj1
         DxDyHLdbJ3tGj2IEH5hDXidQDiEsXN8Q/cE0miTcI1ray9pRw74QATFG5vjffkDiR1iq
         XBrcsT2pTkjPqC2ZzI//LwfeTEl1pIgSSMQIUIa68CjTNfblLCZCa9SsEnCrmBBUgZrX
         cVtQ==
X-Forwarded-Encrypted: i=1; AL+hErG2x5SLpqz1K6EUBZG9Gaz8/9Afh3daq4vTJPqgVC19i+Qi3nizZ5NsvdhTxvdBnQcsPOoasBNwnIQKag==@vger.kernel.org
X-Gm-Message-State: APuU4Z8xIt3mQEQIvU4U4oAxPWE4S7Wy95W9F+89EHxz8BFeZ/NYNkNK
	Sjg5UQw72f+PovBA2OCULMQdyDUUcKFRoW+s7YIrk5+YL5FN/YzXz33m
X-Gm-Gg: AZFdTZd9zLF6jS+TKe+oosz5/sjK2C20SRi8iEuNanLsKBC2GFCVOik2K3JUrNFl+5T
	2a0wZoFcQWw9m10gz7kfeJEEU6Y0qe8DANwVzhCnShXMTDvIKkDB+dXoTPPrKpu0Lby7GUEP+nj
	v0O3ngeJdmnqsrH6hZeDweDId7eMQlaCkg0WMQPtCv79QFJQZyn+cEgqFeyfWGRIvIp9KCgeFOn
	rKhKX54zGVvLYZqHoGi6+z98F/U1Hnx6chGqwsiHZRc5mR4gpvwJzGZD+8LJ8EoFiWztkN9dsBJ
	4/+LD5E9TpfEzXSQo1yQApSDQcbHtfGFTyN8nXJVPmKNAV4dd351wV5MbGsIGXRr3bXSFe37qR7
	HUvonOIOgQjnnEVORu89CEYZADuYmFiISCLusqaVXxlrccmrvvgbDY9yPuZggs98Vc01V1Ukjp/
	TB317CcMdXZwD8hGboR8p9AwcmHKT5UHgpF9V9WqRhWnAMbez+KCSrsg6AoAgxf6cGG2NyMUxDA
	7HKrZPg+RKRMUdviDmpItGlfKyJiuOaR+59oQgnuHi+bmO6trm2P5Q8kdkGSZeiEImt2fnoMi5T
	PHEpe7Tt1AHVEsKIUIKfThTEa29QQMhEVSXlG6AfcvqUiKAQQP7+Gw==
X-Received: by 2002:a05:7022:282:20b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b5bcb72228mr1913590c88.16.1796129190644;
        Tue, 01 Dec 2026 04:46:30 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm84282918c88.1.2026.12.01.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:46:30 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
Date: Tue,  1 Dec 2026 12:45:59 +0000
Message-ID: <20261201124559.2996-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87h5gx1lyz.wl-tiwai@suse.de>
References: <87h5gx1lyz.wl-tiwai@suse.de>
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
