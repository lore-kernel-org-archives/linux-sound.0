Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735606;
	b=BvAt9TSZtYJ5XwxmRaxfxhSk6Dl8TjmgHGwQtoDsiPcDyy5L/OUmroKlomHq1AkS98uf
	 3isqJEMjk041Gi/VP8UUDD+EENBLFcYWF903wSMDiVODrre6bSmlZcTu6SdQ0zALDFlV5
	 WXg75bpbAqd44Ez1DR/gFXlciPBCcnhXqBwxXw6ZUAeqk9fliAUk95GIask1IJEj04BqT
	 VEBwLUQsCPrV0P2WpGy3EDgxViCRGhYsb/HRDjJK1aZXLe1NW9PSWSMPYWupJ6xpINI/K
	 gWO69ekhwtDcyDXmS/2pK8R+O1OImR+MhnX0mOqo9HFC7ym9VQO21XeOVmw1rfRNX6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TVtpyI80l+d3WKT5xe/xzFSPw/xBedMQc8B5t+mjmxM=;
	b=tK3l5La9YQs7t9QjEfHc2LYoGWszADVr+FZHDbsPsmWZfSBxX8pozUH1R63G1xVSiwZc
	 SzJ4c0T4GA6yJxlD2s0eltAMCvQrgIT7UEAZiNu3UyL2HdCHym1V3MA+MbU3RA7f8Lw0S
	 jwnn+QNxsYki4HBzl1DfycSagcvgRNn42kbHaSKK4vxKVYfH9YpYmmoCZy724/PLMSlzm
	 zjiLABZh6OtF4QGeBJLCeT6VpjlBtAmn9IXPWeZEpU0sFkR0Cjq0HEXW6iK705Zt8BNCS
	 42Vo/2DPxp+DfBd/668i1ndr787jPjB9saSOQIzGOnAmkmWVEpKdaRlUbgyBpJV1bjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkU6+uGF;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AB4606A32D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 13:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AB4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkU6+uGF
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so548736b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 05:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735606; x=1797340406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVtpyI80l+d3WKT5xe/xzFSPw/xBedMQc8B5t+mjmxM=;
        b=FkU6+uGFB87O+3kqGoFUsnj/2a+O1/GMODK6NPU8Rrkx2Q2wPcRlkiFlZ1Tgf9IPXq
         LVWah/1/96C0MpI0HqHXep8y0q8GLjAreVwmoyYI5YpsN8uUwyM/6Mtm5KOoNP89wdWJ
         PLEKfnBx3wVFf6jMe3lv98EV9HxNv23rnIHa9i4GyIJgs7P+WbrZdDarfLY18AFNThVV
         ZdeTK8z/kcWYaJspMZr5Ry0bbIcRORnpkAGwUBFSER+1/GZn5QIYkKdJkzLZ5rTk78iY
         2h8qc3p6/+3xJtL7UWbs2jrNl9+uh/wRV86+rAnFCa0LvoKMketO8uDiDpy53SHW6RNf
         5EbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735606; x=1797340406;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TVtpyI80l+d3WKT5xe/xzFSPw/xBedMQc8B5t+mjmxM=;
        b=oEdD4eR5BzxVRBIaFXCFruM3yF05z/LcXK92RD+/37Xg7k4tzR4as8MRAiGyDSx92H
         v96OGIDuNEQyGGOckv9+mqa9vBEf76BrG7tS+udzyaGBVTDzEt6NDzBZpfM0Ug8Z34VH
         a2w/wZ7gF2okLqgGi+ABkm9zCxma7LGD/uivqvowZL//E853F0s7HfQvHA/XoLuKV2nE
         bykpVUfbRaea8nUdHFPN4uqkOE8qHNmuEz2lsxGok2S4/UyTTGAfTKo+iknQK5x2u57c
         4ChyL60FgCQJZtS2ozcoB9R/bOaUipG4EhWoDgxV0TfHQnfV9jhLUwyEHA+92rhWfZbp
         Obig==
X-Forwarded-Encrypted: i=1; AL+hErF2W4vuMpgK9mNcZwXWj63udtwhk6U1VP2NMrfVRx1OXFyPDjjdc9bzj7b1VRN4iTP+gOtpZiFpx4iK4Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8eT0VysSSWCMILS6ZNzkw56w323+szza9yCx0mDsW3OwwnrUSP
	SMqPhDe6hDk06M+TBCwrCz+k08W64pa4P2LQMHGRaKzeIUMkounxu2BZ
X-Gm-Gg: AZFdTZf7sE2/IdRoVFP5tcPkfHiqzm4RDDx5AbBhXwsW92Btow0DRS/5ySPrczWjMs7
	gMAXBNdmltMV//Bzcpca186fot1eQLuIV2l1mIl3/ZpwVZgAot5sEGFe4t4TC8eyzfkoghV192+
	5T5UxiGqJ9yhDfDYNC96ZBY/lJmRtTFFB3mlaUVhMUx6beHLTY2EcbWri7EI7rsYwdkhroPfrms
	6p0dsl7YuFOOU/qsusHLXwLX6RU8SG5BN7bjMk76LQTeE8SS3ChrBuBeMtTv7JVZR65MzEZgh4b
	paKUztCjjgwycraGPcfxK/7kYkkES5ZPXzAsKBr1S0a03XX0bLwYxtvPzycStwGs5+KJ3BRbpd0
	Lcl1CpHGwqsZcpl1i+ZOxqwI03W97a3Pf/4/8ucBxBaaOFWlVBe/45sgG7vBcg1shvuZRw16KCJ
	DvmrnZHPqvRcgUEg7FWsMdB0KWVVgYv+2G5cZnLytvrNBTF3ObP169wNavWFKKsaFiyNnXq8wdu
	r1PhfI3C1z1kl4EBiwju6c5UeHwV4vsbpz+OFjk6LezhytK40Xah9ng9r34ey8TjZ5A8mZcMp1+
	R4AJn26DE3GZc5GdnJ0dcak29Mx3LFg0L1HPzSOXPwM7N0x9V5rL
X-Received: by 2002:a05:6a00:1acb:b0:8a0:5eff:ad5b with SMTP id d2e1a72fcca58-8e39fa23377mr1836417b3a.33.1796735605745;
        Tue, 08 Dec 2026 05:13:25 -0800 (PST)
Received: from localhost.localdomain ([103.178.205.185])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfb3cc7b48sm5629946b3a.46.2026.12.08.05.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:13:25 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz
Subject: Re: [PATCH] ALSA: hda: Validate codec address in get_response
Date: Tue,  8 Dec 2026 13:13:00 +0000
Message-ID: <20261208131300.3777-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
References: <20261205093729.3271-1-sreekuttan2156239@gmail.com>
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

My other patches were reviewed, but this patch has not been reviewed yet. 
Could you please check if you received it?

Here is the lore.kernel.org link for reference: 
https://lore.kernel.org/all/20261205093729.3271-1-sreekuttan2156239@gmail.com/

Thanks!

Sreeraj
