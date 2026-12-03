Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323292;
	b=etBRedsQIViUWavSKk1rQQe24DRpJNUC7MgpUmdS4DgQd7Fg1xeS1E2ADE0tDX/ckHMF
	 sf3bZHoiM3rZ5emmsyR4jtE+yC02iOhn1j8h17qt6jLDLa+/LFg0aobcsA3zo2NHwd4eS
	 iOttPltUfKed82sjXxlIIsRnUbaWI/51nPIp2O9Le1vh9SM/hXepYSw9BpaV+U5zvtf6X
	 3QOwR5FDjvwr/zZJTkvdZsUkVKXJGTRqezEsE0YRCBH7Kenr2kw0ortsfCpvBB7DcXxI7
	 MiiDESrJ3Rdlumv+6laU8XUSQxK9iVSyJ7zmDPJvujmyQAEVTn2p3IMjQaKvAm27bqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=Ofiha6T6D+GNGGoerCDv3QTAnvrCk7uiiQaMSFHrGO9kWRF4qF4a3JOeomsZxTd+jmm+
	 V736uy85+4thqHLatMdMjLbmuisSEFPkzRur7ZlyoqPX1y5uzZiFc6KAK1UZPb39VZAby
	 mZoXPexHozPsE1InFiPRwMpZ73yFQWo/402jvnspXJTgdulLy78bZ1srhceKJ8r/EAUV1
	 LD0OolPaCNMtSnAfmC2qpbyLDX9RJPUJYTIc9A9iF8JeQMxwgPd/uoYfMapinYBFsWQmn
	 LG1fDCc/dZ/p6xvvzxXKARG8L2uvRmr3sMWIuUjXxXNGG1vggBbeCaQPtCZ+LR02yhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqu89rj8;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D0FF606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 18:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D0FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gqu89rj8
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so128789c88.0
        for <linux-sound@vger.kernel.org>; Thu, 03 Dec 2026 10:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323291; x=1796928091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=gqu89rj86TX6kIByQxq5DE3q5sLKPjI64DeL9TmMR5B2X4MF2xu82SgAT/Saramzrm
         rUZRFTznythwclRafcZxfR7fX6WIdspy86055f5qafCtir5TtEBNh0EL/MXWxvpQOVEI
         ltOUCVrD0vkhDmNR7PbXMwFW89S/mtM7Y+G59Dk03ysh0C9yqVqaQ2s6fyi/pCo1ruWb
         6RBC3qLRb81l7rq8fl9s2Ma24tFOYyemSHb8TBxlogG12EQth9MfIa5KJ1fiaOOaBgBk
         It8pXcyIi4CXSy9nfH7pOCDZQmm8J7F5iViiFVqTzt+yYBHUB1LKMDpJWJ+EM7Cjg7iH
         ry2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323291; x=1796928091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=y0NM1k+L5gGDkeuMn/9IbWw9b26Ax2eDMFBpMvR+BpwTjsPNX4YmJwg36d1v/fHPgU
         17W1zrJWXQ9Ds0n3MK/cFv0DIK3Gvx52ONBMV77Y4jkb+HxlEAz04yyZEbrK/Eyh5pUE
         GJpvk1Ua/fDUHZDT647dIiOA1v1y3SyODGbuCSrhknOJbHxHSTy1jXLFVCHOI4NopZt7
         CjNR+Uj/SlHXGrAgI2NIRCZt+j/B2DcqOm1vKksVfkjLTAQChh7KZcdGHm8PdnExg4jH
         EADhUn+KaITaSkmXpzhv0NtJtXsPLKZjGzbs0gzhHcwUP2+TdRhzveq+wNmvl94yb4gy
         5gOw==
X-Forwarded-Encrypted: i=1; AL+hErFAD9Tgfs3qTLWI6EWCA9zEw0Zv3bECHN6FouIWkBmw7PDOIZCoundBtQAVHEcrGrOQVme4elfBLf31Kw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/U2/1+MbnyiKVW/D3hKnMiNErJW1vJZ3JLWYTW0twWL7CupdAb
	mH6YVpF14n9KQ7lFp228BadeBXNb/h6CvEpph1WzrOi2XEak1vjOuj9Q
X-Gm-Gg: AZFdTZerptyv4NFBT0JTlcpNCJ1fUGFMEdfff/2yeOE3pf04txthINiZr+hyKuEkk7E
	Sjfgy41Hh6U2UzErCvv9dioZCz4KM3whHnY1gkJ2C4/5nWk6lGcZauqvn+8uaM90NwLnmoOUT0b
	ydbj6igjMTd2VSL2MLz1qjY3ymTk9TheSkpIKx6mMvfLVaeJb/ZZLDjzSUytMWWp3BQbNlWHDcF
	EsTqwnYTw2oALkAVgnPrASZwfJwETSG4WnzLGzn6y8uWeMPXbucXsh6DNtGoqUWAGF26v9P5NoF
	Idc8/zeO+PSp72COtgvpv6P+/l99zebJFyYAOHAbC0MhJwnVD2Q3XqP7SVbOV7nLPYvYZrETuF0
	KNWqgvx3JGy8VELcdIiSWw7cOCGjzmaStk8HKeRupxqkBlOb1tez0426J1AtBlF35Nt0pkzM45s
	dHheGVCuW4Y05Ygn458NM6GP4dhdSXUgBMDyJ7TgR3yCxHUy+o8xWXzV5QV1pJK+4kgs2A2AU7H
	tMdYyh6hE8C7KwPK07bBCnfEtLHEpNv8o7ZJUmtL1qZ/0UHFG+4brk7wiFO00sg4N5yqAvQlTIj
	ZKZw6EVHr5ot0x74WWEXL1lUq3J3J38O/ZFhQyMz+hcnMJfTUdrgGFwsbdZFllHCtAyZkBqZzA=
	=
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr43673702c88.30.1796323291319;
        Thu, 03 Dec 2026 10:41:31 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm116212363c88.13.2026.12.03.10.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:41:30 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: jonathanh@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com,
	thierry.reding@kernel.org
Subject: Re: [PATCH] ALSA: hda: tegra: Fix shortname truncation warning
Date: Thu,  3 Dec 2026 18:41:03 +0000
Message-ID: <20261203184103.6272-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <877bhrwtm3.wl-tiwai@suse.de>
References: <877bhrwtm3.wl-tiwai@suse.de>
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
