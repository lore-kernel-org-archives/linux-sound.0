Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888362;
	b=eCBIU+grcO1Hy8dVLhehsdcyYk2SREj2Q082RTm+l7Gre1hyU13Klur5zZdsdSjrJQGP
	 yI8fWTvKT2S9LMUoLkbQs3wTL5F3RQ7J9ONTIe2rwnpjOKtp0Qb2DHrcXcdCIVChjccAT
	 Jp3KIZstjIro8cfOc5rnyEuGNtlUHzTRwWlTXZ6jqjPxnClf+THTWE/6ylCy63xFH/hRA
	 7HSNZQpQexvG02yj0AaMx88OQrDwAkHJxbohz8YAbZgwiIXsrBeXFAwTewEnD6K4lJXIw
	 neJZ/9BFskV4dvCJmZOCmUfNUKtESe4PEYO+15915zfAv8O1CvwcFsO2Lq2bbMXmQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888362;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0ZkNe32UzSLbXmJTNPh859T2Tf6hL9vParIwjgnhq7Y=;
	b=0XSDQ8aUoV1D5EKHh2iQ6HwNj5qrXuQh53XqLarL7E4EcOFEuLUgsIbBUQG7EVcWJ1Au
	 OQnNVOkchvcObwOOFoLc+RUyxv/zIQlh0/s1o2FipGkRoAAqzW/sk3ydKxGJBiJTGSspC
	 GkpRftiwhQKYNe+hDT+A3/qo6tGjF/TRb4IGjPISH577EQDPDnaasoGHPTwVqk38TwVuu
	 1a9DXXUSCDOGwyj608/V0Mti/sORY6orC7rgyt8tC/IYt8K5k65spVHCUtchiHVCB4tAl
	 kWthuPVhxvyD3wW/PUe9X1oDeV1sRjm6PMnQp2i0PJVLJWA0UyLF5teU6+rKnjUcJuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="U14x/Dlp";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80DEF606A31D;
	Thu, 10 Dec 2026 07:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=U14x/Dlp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=0ZkNe32UzSLbXmJTNPh85
	9T2Tf6hL9vParIwjgnhq7Y=; b=U14x/DlpKx4S8NMNurEblipaMC5+RpD90BWDZ
	aZdftdfca101Kim12h5xIcJLYVWMlUGXfm7/HVPwjH6ihvLvmcomXOjQynkUhPeV
	GO2xqTI9Dk7oRYiGSP+80pIrxYnLzdlmz77atjvwL23yvXJ5thfbJaQ/aZXjLK53
	jOi/Tc=
Received: from [127.0.1.1] (unknown [114.214.183.134])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBX2j4TVxprWbtJAQ--.651S2;
	Thu, 10 Dec 2026 15:38:59 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Marco Giunta <marco_giunta@outlook.it>
Cc: alsa-devel@alsa-project.org, broonie@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, krzk+dt@kernel.org, lgirdwood@gmail.com,
 linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org, perex@perex.cz,
 robh@kernel.org, tiwai@suse.com
Subject:
 Re: [PATCH v3 1/2] ASoC: dt-bindings: awinic,aw88395: add the AW88461 variant
Date: Thu, 10 Dec 2026 15:38:58 +0800
Message-ID: <179688833891.884747.3640909126048405176@mail.ustc.edu.cn>
In-Reply-To: <SN6PR19MB2303D97C08A4E455D5312E8FFC552@SN6PR19MB2303.namprd19.prod.outlook.com>
References: <20261201060310.2982169-2-xiaqinghuan@mail.ustc.edu.cn> <SN6PR19MB2303D97C08A4E455D5312E8FFC552@SN6PR19MB2303.namprd19.prod.outlook.com>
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
X-CM-TRANSID:3pYKCgBX2j4TVxprWbtJAQ--.651S2
X-Coremail-Antispam: 1UD129KBjvdXoWruF1fXF1xtw48GryDWFy3Jwb_yoWxKrc_A3
	y8C348uw48XrZaqF13tw4xua9xKryUurykJ340qr4akry8XayDGrykGryDZFyfAw4jqryD
	C345tw48urW7CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbsxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IE
	w4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE14v26r1j6r4UMc
	vjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY
	1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8Jw
	C20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAF
	wI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjx
	v20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2
	jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07jbVyxUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiARERB2sZ5KQIhAAjsb

*** AI-assistance disclosure ***
This reply was prepared with an LLM coding assistant; I reviewed every line and
checked every claim against the tree, and the decisions and any errors are mine.

Agreed on all four - the patch was more than the compatible line needed.
reset-gpios and firmware-name are optional again (the driver parks the
amplifier without RSTN, since the SYSST fault bits are sticky, and falls back
to "aw88461_acf.bin" like AW88261), awinic,sync-flag is no longer rejected
because it describes the driver and not the part, and the dvdd-supply branch
allows the supply for the AW88461, which the driver now enables with
devm_regulator_get_enable_optional().

---
Regards,
Qianhui Xu

