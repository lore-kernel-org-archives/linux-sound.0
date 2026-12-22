Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942785;
	b=ZRFldfY7LGfsTGZ135e5frjIBWIrikHB3hM0c5HyYrR/VenkedYp6jvc+6i4OYj1y+DP
	 61sSY37EQ70bSKm5BdL4Ne/IFQqDPxHHEP02+ArZH7Fdub+u7PyymNUIcdngbPXpI+Dem
	 lVH+jw/QS3Wb3UMoF9ewj+J9cuoH90iO3W4X9tJcC5efwjxjVSzJSS0TDOSti0Lj6ffX/
	 RFqOR4XZctHbGRMXBOB7IVkBcTUDdbgs9VQK63PTqIM1uFUWg7dCuDQNfAlvnC+OjA9J2
	 Q8C3bjEvcbaaEG2LgIUhdtVBd9OE39HI4FyGCWxeLrr8ax9uuCf8/VH525XH/AkHg8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942785;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=eO+mCocmBrx4zH2CCxkNumaf6uCZIOMvzpgY9kvwqe4=;
	b=AhuxosioqXzBqsSQObjv1TYuuYkSBBp8CVBrWK8DpqZ/hfoYcj2aoy/oZACi2RUgc80r
	 aKkdMVecMtg0fxCymMa+GzEpg4jSEbwoveAjtlUmR41k80x9kycstCo7OiIQ5LjG6qjda
	 JzTDNEUHdGsFpxIYfiLDwWL16xmhnqCtcZjt6uw6hRgVMqgE+gKexHGCFLWYCaJTT+Rrq
	 BkbvgJrVf1Jqaq2cQjQENL760vlNzdqxhCoz7sRhh62A8tv8rhl/H0l5pxo3FSClydRcg
	 JND4wnxm5zmmGDv1R/D6ilgKEn+vlBixhDEAhULnciPVa7DE1zB9OgeB7xyC3b1a+0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=eyWEZV5f;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0787606A31A;
	Tue, 22 Dec 2026 12:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0787606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=eyWEZV5f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=eO+mCocmBrx4zH2CCxkNu
	maf6uCZIOMvzpgY9kvwqe4=; b=eyWEZV5fOCSdlPYcZdDk/xK2EYYfvgKaADQOq
	aQnt8YWEU3Pr90M8KUV3PMBWM4N1SyBVY+XpdNJ8AOQ406JwssR+13GHr2tVNlFV
	/vvA0SCrD1IYKirqb8itss+nM/2A5NC++rEjn1HuFm8/XQWdKQHVRQpXHR58Zfx0
	uIs5mQ=
Received: from [127.0.1.1] (unknown [114.214.182.109])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnMkL5bSprJdKLAQ--.84S2;
	Tue, 22 Dec 2026 20:32:57 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: broonie@kernel.org, marco_giunta@outlook.it, lgirdwood@gmail.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, perex@perex.cz,
 tiwai@suse.com, linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/11] ASoC: dt-bindings: awinic,aw88395: drop unneeded
 AW88461 constraints
Date: Tue, 22 Dec 2026 20:32:57 +0800
Message-ID: <179794277741.1339814.2491305399970651067@mail.ustc.edu.cn>
In-Reply-To: <20261222-gay-tarsier-of-effort-6d988b@quoll>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261220030550.1032198-2-xiaqinghuan@mail.ustc.edu.cn>
 <20261222-gay-tarsier-of-effort-6d988b@quoll>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgCnMkL5bSprJdKLAQ--.84S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xKr4rAw43Ww43trb_yoW3GFc_W3
	y8C3y8uw1kGFn2gasxWw4FqF1a934UJ345tr9Fvr47u348Jay7CFWkKr10va4xJw17WFyU
	Kw4rX34UurnFkjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbV8YjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWDJVCq3wA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJr0_GcWl84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr1j6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvj
	DU0xZFpf9x07U_HUDUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sptqZQbQAxsA

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I checked the cited
driver and binding files in the tree, and the decisions and any errors are mine.

The sync-flag rationale was wrong: awinic,sync-flag describes a hardware
phase-sync input that the AW88461 does not have.  Only aw88261.c:1266,
aw88081.c:1053 and aw88166.c:1719 parse it; aw88461.c does not, and it
should not be allowed to spread to a new device.

I restored the awinic,sync-flag: false constraint for aw88461 and kept
only the reset-gpios/firmware-name drops and the dvdd-supply fix in that
patch; the corrected series is now sent as v3.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
Regards,
Qianhui Xu

