Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182078;
	b=uwOm8yIsiYyzLg0RVFk3FTxgE02rhOjadnUujRH1cMFUAFtwzO476Wvf4Z9LuHoN4Dki
	 MkG4s11qGiANYoWyIAW21P12hFp3ifSoq7ngUC7j+MFQQysOclk6+Fgq2kk1tR2wFqmUF
	 dPVZC7RKa3MqP4w1kChmHfqHsEwPrWWGnyZDatwLhU+M4mJIjIxLQ1fONvmCBcv43zOYX
	 MzpBqHO9BrZXXFoFarRjhXefyI8TDSvp9SRRk7FfV1H9Rt4FKf+YUyKN3+S8URGbyc4hJ
	 0dVEm/BOrHwAKI5ST5wt1XaxYx6N+tnTBGE9MYmCbX1Eo4Uh9eE8F2kmF/bLlq0XO4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KWajeaSbIj767RiQiEdBbX3dltlDCxw5qXRSorcOBuA=;
	b=KBSw9TGnjAc6n7tBC34OCPsvmexJLrnJA84DKdUlcbE5GoMVT4VVEa8H5nlW5Q04DatA
	 MMeI5uDXCHNYMR+IJju6Mm9fvBLKcuTNSsVLWFL42V7weAR1TDX24dHy3M0OI+W86M0p1
	 cS/ioxdkcsOgmTJ/TbpKU8OR7D0kmicv2ZhqbXDG8mbm1BZZvwByRFA154H4vC1cbgcfm
	 q27kmbFDkNvs1kebHJG4kysu8zMT7vOF1SX1rdyK+JVQNK3S0f6WADx/cDIwH4gKqp4YX
	 9Ir6bCMcpvbWbkSrCKpsdej+ejLFx9WLKdEnyzcvhSb0VfY+VRSsCfnef9BbruF91UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn6o1SR3;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65861606A327
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 17:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65861606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn6o1SR3
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94a7abed56aso305164385a.2
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 09:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797182077; x=1797786877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KWajeaSbIj767RiQiEdBbX3dltlDCxw5qXRSorcOBuA=;
        b=pn6o1SR3idXd/ObUH/aHfMVM7HdDk0PFjhJ9vCoG/+3GmE0IRLZ2STHU+8rrRTnWxc
         NNWRCJ4cDPVYC9A6M3tfsLNHlXc7tWLsaPM/3O04HQq/O3y0uy/vlnuburdqBHJFRHzr
         Oj8dulGu87Frb9jFb/JWQQEJo5Lxa7krWPk3+LiFL1fLXyx/6hRqTn0rsmMHGKsZPUzp
         4+KSOtel+JZsdoEcAeY+xCDzA1hk76uXYfT2MJZJB+zVpk76/U+kEV9sgFtmMV08ySKI
         Q440OydrUucvGSn7MxOI0StJOEN5X3lYRzJGZCfXYmECuyr9ASUN9AZGY+FYmH3JCAHj
         329A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797182077; x=1797786877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KWajeaSbIj767RiQiEdBbX3dltlDCxw5qXRSorcOBuA=;
        b=FqclQ2A8nHKMA3hfsw3nYq2edyW3smkQuZNCyx+tccltFJXorRL4ArHIK6TSzpnCL8
         6dU4DdtJBNru9H403yKa94PNI1IZhxYK1vE1zFY7bOJu6e9ZIv2Ysy0ZvoA2ykfXXRVD
         CSE+8PKOTvI2G1Poo1WTsSQIEh/OMXI4j3pWcwdkjVhLF/0kkzwBX2Amu6BujbfzMDcr
         Wnuek2koghQ86wHLyJt+XZ18XpwchpA1niiAG6PM9VFF8Au+v8f+S0LXxHBSNSCrUfi3
         mapi8OACYX0s0VwL6jYXPAZWS3CIqp9NEBXosui+doOscYUVQ8SBQSz+FVfR2pLCYBYE
         nYfA==
X-Forwarded-Encrypted: i=1; AL+hErGSirdZdmxSFNIm89qI0ow/NEQJhxNm5DCbEPhiI+hlVz4Vbg76viQNsRzprJiyu9udzZYC1opXIY0edg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/32+vn4mDFkWlXz7nNuCGftSMGmARa5h0GWz37kAH18JOrsObU
	jUYlotJ27j2RlEPGErTIL3nBfKVBD5TqC1ndl4gwb3mcXZarSTmjEG/X2n7/EFw0yRk=
X-Gm-Gg: AZFdTZeKcvy/GTa09FXwBe7Ka9MCUL4D7zvlfAe24Qc9MvxRs48LaAy1sGWQ2LSLGya
	uEh6N3Jd4LnuzHk19fFsIi+AxfDKu3nqRMpjyqsLCZhpsbawHQwi0kfm+XpZxkIjpEvqPsPEUDD
	A2Hnkc+8+fdXBRzW9hKzA+FbMItp9HKP8Af1ZdBIqhL7OtW3vNrJG0eZCMwe3jumTAqCetxMfdS
	Hm6gWsTl4oXg/txs3OYcaFCRJmjypR3qp0czKQCX4FMQCbdPdfCO6BoJx9uhp7mbZTGUVjvEbf4
	QJrM9Cx4kjZd/HhV4pjdlTvJf3lc37ZmkKEs0EQIn4oN+Utx9UzqQcoYLn3zCUr8GMyeldetJhm
	cprYGrwQCHsTmolCvRYNO2iZklR5qw4QMZ2sknsdXnBbR0Uv95nCVIqlHDzJRXsL+Mt66FAspVS
	203NqVcQoM0aosotksWPexzm8ZqyH4HRbB2qb+/uVIzQdYMncYCjD/RSMxJBfrGdfUWUwxE9WWC
	2DgRDOZEb3lIYd23fGxnIC6Yuf15rA0WjyTd7TEBCeEAPgrZPecwLPqDchHpSTNXjJtB2/dB4Ue
	gRmyFZHSoB+bL64IrFYRmiUOXPIkKiQMyfXRVepZdn+WRxbXBMTQQlUbg4ALyZzJe3JkYo4s2Om
	GVrx45U7sXooZEHyTiUQGnau3MTd1A9kzdNRPgZW/aTwwxCHLtcgF1eKWaGyDfx1a4+nX82/5
X-Received: by 2002:a05:620a:44d4:b0:947:1d0a:c8b5 with SMTP id af79cd13be357-94b0037edc8mr776679385a.54.1797182077235;
        Sun, 13 Dec 2026 09:14:37 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2732a8b0sm196212385a.19.2026.12.13.09.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 09:14:36 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Sun, 13 Dec 2026 13:14:26 -0400
Message-ID: <20261213171426.206377-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213164849.158186-1-jdsangster24@gmail.com>
References: <20261213164849.158186-1-jdsangster24@gmail.com>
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

Hi Takashi,

The Sashiko review of v2 has a point about block_report, and I'd like
your opinion on how to handle it.

jack_dirty and block_report share a bitfield word in struct hda_jack_tbl,
and nothing locks them. If a new unsol event for a jack comes in just
while ca0132_unsol_hp_delayed() clears block_report on that jack, the
write can undo jack_dirty = 1 and the event gets lost until the next
plug. v2 makes that window smaller but doesn't close it.

It isn't new: the rear headphone jack has the same race without my
patch, and cm9825 uses block_report in the same way. With the patch, the
front jack has it too, but without the patch the front jack stops
reporting after its first event.

My idea is to take block_report out of the bitfield in hda_jack.h and
make it a separate bool, so that the two can't overwrite each other.

Would you prefer:

 1) v2 as it is, and the hda_jack.h change as a separate patch later, or
 2) a v3 series with the hda_jack.h change first?

Or would you rather solve it another way, e.g. with a lock in the common
jack code?

The second point of the review (the other jack may be reported before
its 500 ms are over) looks harmless to me, as the delayed work runs
again for that event and sets the output then.

Thanks,
J Sangster
