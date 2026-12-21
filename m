Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870380;
	b=DyOVcMIGifl902dMBu1pNJI/S/LrhGPQEoSZ+hQy7L4p4CLKDTtmOYRu7jR6yDwPNnK3
	 XO0+FLJ4UBbCMb8M/HSqajSE3XKftYoaN9zkP6L8exiN/XeblfyC4fNv1jVShUSiXYEP9
	 /qxs1DMZhNclVw/9K7OG+KJiJc83Kk7Gi9yRDIPNmJGZVBCl4TEdhcFvvaMsMn/TTT/aa
	 Y4i4Ncl95vfIXl0ep7z2IQyJa7l62k8j/bp2RqyBFDq3jIJUESx38mfxhTLslVFwnSMPA
	 5TxBTiIQeIf6M1kAA6+r4L1+wQC/UnxWtH4hzWpi5FqJFtonciiAwMOpy/Ogu+/hW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=iYRZktQr6LLZdAJnTxwFs02z3CB5RJ74MPmyul63kMxnlbIHXxGNVfHua8ayDx559fBu
	 ZObXU8WY6NvTRWln9IEVUmBbOoCRY6Xoy00ysiLvVC7DSC4RBAFJbZ+VkQznrfJ3KATiW
	 tLppkX2NqWTbttXhifV510/giaGQq3mGtk586mDFIB7LNi83N0Fe0SK6UZ3STfOGIerZ2
	 gAoQOUzOQ00jkMVmU5D9xSU9vKMAAl6GerSGHNZ3bHbbi/lRM6xH7odA0DM8nZis0uMKJ
	 c2TLCs9Vv1R/qaJXXZnHPEm0X/kkKyX3u6ap0w1O5xGk7LS/aDH9uINj5BbZ+5ZsFUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BX+K1rvO;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB49606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 16:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB49606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BX+K1rvO
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94bc68130cfso386906885a.2
        for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 08:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870379; x=1798475179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=BX+K1rvORTGdciqze3Lj+j9Cw20MaFDyBI8lsm+Y4pu2ls0p8VbJOOAEpzAwP+1doh
         ILNGqD3FWA/LJ6hXn3pd0OaIIOdvgegocemqd5wcbsDqZgSRZqE7FGLQaozWOP8K4eVg
         Hyfms5iDyMwy0KG1eLGrRKM9qQExOVd79xZNTGJDNnpS4FTjFAaQ4dbVnoL/mDAle9BA
         +4srwbVZdYz1VcQdWW+S7t+FRmRJ0f1N1iSJ9829RsTkT+qjvFzvKbI4QD5OyJb7OPnI
         2EsprNs/sLj5St75czvkyXyc56IVJp+0IcgwMeAWW4hzxPpuICmHQOnObhnsMnTT3qCw
         7BEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870379; x=1798475179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=1J+bFTaZjsj7paTlExnIJPB5zRXNT7bcjjbq5ef6njUnFR6zkIJS9UFswLOnyJ+VhD
         x8eCuAk7MkQu31Og0TKYqsvBzLwGjVXvUe5IdbtqzRoyTatvM1rRNTc6ZPphCic+J4Dt
         9mOHm/rkDcyXpn6Najd+eHxtkVie1K+zF698nbly8BYmSv4Whd9MpcsRiC+8qSBKCsFQ
         5eCa52YaRvbGUOJYrocDNuVG19FBJJ1bXEXlaGnD6Q3hVH7c1CQayxdbSa9LoEMh9EfN
         6zhlaEaRselO+dQ19Y2klQOeLU3Ne1fGEUN6q91/wvMMT9N7cRR2LNmCrtqTdmD9RrEA
         MMAw==
X-Gm-Message-State: AB4q+uGGrDqdlxX8b2k9noLxWgGExyhEYUAX9bo2Ygbj2FbqW14UKlEi
	7TjtthfyWYVX0nX1Hv94813gOSnQJ0afgeN3HaAta/UZ9sJAzzPy2w24
X-Gm-Gg: AZFdTZfUpVRneU8nlxhuA3/x3HEVsCs9QndBkQ2W4ay3kIK9bqDJHc+MdZQwMQDnoYq
	vz3VZk/BKak6InS8gaV0t53xLDhtYD8uKPO8I29fsq8iUGVEG2e2vjlk592j8BYGsf8muzo71h8
	IWv9J48SmDV783SBL0pufmIxI2rYKFJXEhu3Rg3L9JY38tbDC2hpOwqZZSLiI8HzFQEEjyVkhBA
	5wsR2iRCovAwopP8SdQSicPN+jL+FrX3zTgej65gNbfsbKkBWo5PB3WaSMQA2uQS5yQD7WYJjbb
	512QuEol4DR0K7ux9NPt7SfY9YPOnIMdXVkfpmLvjbZDtIAR2rCmTTvmmpsrfHIR1hjVXanvQlI
	meBtQ+q1FRWA9eJctAJT1+cLUDNphPECS8I9MKw1V/eLkyvXHoOtqs7cktdLD3VqlV1iSI70iP6
	Q2ald+/S+3ORIiODljDI6FXL9KacXiqgAPC9rh+1c1wlflIfTHbOSFozI5NP55rU/vP+4xfFpyM
	53MFXin8fhHlMkuq4Zm51rhFz9dq3t9R+isZakz07ZwXAYWmN4FrXUwfCUeftitOkkq1Gab/FMd
	7Lq6KYb/2+34z9N5gfgfuLMZLyJXysZ42tfT2mb6RPEZXWPX6nxUxMR4kqId9Z2NZ9wjsKRGq4H
	W7xk+gPJOxoIG+96r/wKkWmiMACRnbA==
X-Received: by 2002:a05:620a:17a2:b0:94e:c429:1f0a with SMTP id af79cd13be357-951d9dd77c0mr1511924485a.8.1797870378645;
        Mon, 21 Dec 2026 08:26:18 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95323cac1a0sm405608185a.37.2026.12.21.08.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:26:18 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: pcxhr: Don't lose the resync request from the hard IRQ
Date: Mon, 21 Dec 2026 16:26:12 +0000
Message-ID: <20261221162613.13601-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011756.18685-1-gyf161023@gmail.com>
References: <20261221011756.18685-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
