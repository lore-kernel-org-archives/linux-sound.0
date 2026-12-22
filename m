Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928635;
	b=kwNmS9erTDmhDDKEKcU4JRyTl9InqMZyZdv8Y+BS778nPGDnBeR2GlQ/GIK03CpG8u5R
	 Rq/uu/oG0KW201Fym5rCUOikunkK5NSkKcez7KEm4jPpv3GKRt3F+xXsViQH1gC0qiAbC
	 8atoKZYVKtta1HdrZcyJMThVCEGh9BHovlUYggmytt3HXkdxe2ctiPeFWF0cmgaPSws/4
	 BgQuFPqA4kYhsjI2HIOmEM/nMNNubQIlUBswLdTXak+Wngu/Z6zvInoxXA7EMJs/izjeP
	 KydoKSz8G6EkAtbnJK3no460KlWxqklITqlMeJgfe1a6YcRZCt91s1FAfCGUY2fIKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928635;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KRVGx2rDBDTjZcWYQDrP1Xu12nP4518U7MGdH3z54j4=;
	b=Mxr+Cd5elh/nH8ueZLP68go5TSt0mB4LhtntkdXQ9vMB6IC5aJL8H+YiXNh+o2Z+AaTQ
	 Pam7dOA/kTSkVKYQCU+IYm56rT9cLevWjZbHp3/95Dr9i1P2WYlbbkp0vQE9HPH2/5aZP
	 SwvDjVu1eujRPTZX7VLtb7Ospi+A4eLZSSoH0nB2aYSjzXe7ezwydn57C5UztA2VUIblW
	 mwVaXYCfJXe82M/xsxWTE/JZQGJhaCThxY/HItx4/VwDkV/tLBJe8IJNpR7FaxiEOnX91
	 or8SUaxyn1RbaNX33q/z5U7X1kwlyAPOs4omCAYkxBuLX9QOD6ryEdpL5DRickWsayA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzfMcohN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9825B606A334;
	Tue, 22 Dec 2026 08:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzfMcohN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821821F000DA;
	Tue, 22 Dec 2026 08:37:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797928635;
	bh=KRVGx2rDBDTjZcWYQDrP1Xu12nP4518U7MGdH3z54j4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nzfMcohNJaBmPPqB5GQdqdMViSX0ONM+qrf3sBkv3falzbvLsPOsk/dKdr9Yqlbni
	 NuCFbjzs/dkwHKSk3BcJLNSagksWME3P+rzdk6c4CqJatNAslqaKpE50GxCfjHTna4
	 PXqNmgn1cLZWzY9Hocequ9tjLgxJI+Vw9+Rkr5w7Dj7X63cbYwxKFHPfJinNWcCtbx
	 tV2DNeNN2poCv9fVOHw2+imVAArwW/cvFFA90m3S6lAyrXYVTyMsXXJYD7oP67l3I8
	 BvxhLDSv4pyQ9Q8OsqDp0p7oQL4fH+TBylm1qMyPyEgItHoDe+VoTafPz+HO5RwN8T
	 SOTA6a8cZ3s/A==
Date: Tue, 22 Dec 2026 09:37:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: broonie@kernel.org, marco_giunta@outlook.it, lgirdwood@gmail.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, perex@perex.cz, 
	tiwai@suse.com, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 01/11] ASoC: dt-bindings: awinic,aw88395: drop
 unneeded AW88461 constraints
Message-ID: <20261222-gay-tarsier-of-effort-6d988b@quoll>
References: <20261220030550.1032198-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261220030550.1032198-2-xiaqinghuan@mail.ustc.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220030550.1032198-2-xiaqinghuan@mail.ustc.edu.cn>

On Sun, Dec 20, 2026 at 11:05:40AM +0800, Qianhui Xu wrote:
> The RSTN pin may be tied high on a board and the driver falls back to a
> default firmware name, so neither reset-gpios nor firmware-name is

This is fine

> mandatory for the AW88461.  awinic,sync-flag is a driver capability, not
> a property of the hardware, so the binding must not reject it.

But this I do not understand why. If it is driver capability thus
completely wrong property, why do we agree now to have it for a new
device? If it is wrong, for sure should not keep spreading to new
devices.

Best regards,
Krzysztof

