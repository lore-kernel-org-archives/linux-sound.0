Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090399;
	b=1maPwr+DfNFmhrkRu1sc3G1c8kFGinuiejLsTA4Eiv7WMCFS9rrt/dQq0TuXL6WJPyIY
	 qu8T7KePQKdpB0IHnFzErFZynnbMBud6GHM1IspGabL1zI4mVLCevs8LBeFaFdlvzwf/0
	 UzEZDMg6fWmVxPrPccQFoNB3HiAyuJ6PRCXYENIoqnmim5cYisXeiuuNdJkZTbh5uysOX
	 xJUVv+6a90N8VgFWA4khN2gI1TqFHaNvvMWgMxJWw1mbbnDfzx25vi3cMGrJRrdQvJdSV
	 QsdyOzSMim+yf6MJxehbbcihxajFgSppJzTKd+5sKBCv+Z+Uce0rtCowfIU9zySLJFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
	b=u4GyEtj952s6iaxP1svBLrf0M6A577DoPPk3/X5E+brvKAMZvj+Y/DHy96asHZfwPJH1
	 kwo7Ag8x+uyzrS9wPjPiBWBZ1WsZOUnBsccScbHSc9W8ch9Qixk6MaU948djvmg6LPMwG
	 yi8dG2pVqJ7t5WuiB4EVnjwJruf6TdmIA/eNijk47TUYGY/v9J3OX4XLw03KH1TZVJowM
	 HknmsD36hM7salkhiEiGiVKR/qIw7AgAkb9QkvC8oJlazFOh/6zmWoCswDVLl7bpsj6gJ
	 ms+gIHP2OIuUOqQc4pNhcCFpydecmOHALKITdAzCMeNx+IJibmSiZv1jqnH3nf0X3LA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxiXqLT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25DD606A329
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 01:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25DD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nxiXqLT9
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso5422994a91.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 17:59:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796090398; cv=none;
        d=google.com; s=arc-20260327;
        b=NsSaSm8HP82LpQ7DE4/RO2vr/NFbEKpoPNXau15xG/Bpx3+iFvwfbiFeAOuGeg+wbA
         1421k+yIQvOoypOywjId1HsJ9fauxDlA9Bfoyn4QotsJNdd6IX3AVesqgie2zbNUiIW7
         j0kYkSgNhORPiv6KoHd2rN0mOP7i6xfpo6nNplwA6UtawDyTqUD3jDNVFUn9KTEvnWXq
         83OjzwwzaxS+ItVcXo7IuyC+At9XxhSoulJKIpP2up8aDDvfht0hFj809hd4esUjNbd6
         cbg4TE52mLT/5M1+WLrph4Lslcgvy1UfjWzIUikmbnod4R8OP5vUEufxPG7kveYkPIOg
         rJhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
        fh=6o4pMeHW0AwHZh2rQkFtcO+zIHnWJ7HVSATL2RppGq4=;
        b=XqF9WaAnLpGnsmWk9C5nzsjVpX8SKf3uegGx22cM06b7t4p8nSEDiylIvk560KibjW
         yEnWg8ZR/I87NDnGohKyjUKQHU+cmK1Fsx+HsCYZzb4PrXAmlZ3oZ7tA41Ditk09m+Qf
         VKU0DDkucTpqKMJcZmBvIQ8Z13QlAZbWkuOqSllZdT79TTc9QEz5DC0zUeloTr6+jiDi
         co1jv8tF+9UxiNLDs30MwuXXphv+cMTRZO5S8tzfAKI1UWOfMsGZsPbNOGMCJUeQTzzD
         kCndtn78tzd5LSwY8vXgu837xopSYF+i3+qdb6n2SldHZPU4hwNFqZQH2GkqHjJ+OoBB
         lERA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090398; x=1796695198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
        b=nxiXqLT9BcWiH4BBCvv2OLP6uoDUzNWcQWUw42Bl5u71jgdfgo//tGjTfN7/wZN84C
         dfRGzZvFSfd28YlOCLviWpfkVvB48+F3IkIaL5enVLhiRZRGZXi4Cn2nNeqSQ6wCll+1
         /mRBnNijpeKKK13MAEwVSC4Meop0rBrJs1FKrRRqh7TdzmztiuTQUrj9g382IXWp5/on
         QD+KgpndKNY0PoB+vzLwpHVTB/O/HxFMxqlkTek1bSs31G9Mn5hjQXGHeXEsl8gDSsVP
         mvbKadf9hjg+BxGvzwdcvGTthy+J0pZ5RjASTa7kx/nUJjfq2hbK3DJl1eo8W9oiepyg
         330g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090398; x=1796695198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RE5cCpTARn8GLsEXCGn87zXwt9R2MRIsBVugNelhIo=;
        b=d2y6ytmIh8m+kWmWlRYv8y1CBK6Sp9bTLIhLhrGdgEHR3H2kmyJzwxCzGgx/FTiE+1
         AAfxDEC5QJswHEJmOPt8qioFeNJSUjr+oC7dlhGTvrwnnly+LysTjtB89XsZhV+HAc5d
         Hy1cWtJvuTWb20KqQBF7TKol8uZBTj53A/jm/kyffHq4bvYZ2c6BBSp2CSMh/1NIv8Dh
         Al4tm6Na9tnakjBrVpuqZym54upPtSMEXimWYoJBms3B0Qm11sbz3OMJ9q5do63qGVnW
         WB1NkWp25UJTvcKU5ppM/Q4GSgZt36bSaPOMo52OhE2+bqRdHRkhtwjn6PZLnX64xwv1
         eXUw==
X-Forwarded-Encrypted: i=1; AL+hErH26HuaKpTNtHD7e68i8hvYj+Pm89T3z/Gu7AUTvXGrlEfoFEOWhZsShAHC+a+yZ1nfpQ4x3a3i6BRW5A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+wP9B2DthmGeGw/XB19kp2UL35gvR02kN9L7jaF7r0aq8TIntX
	z2vGY07HQM17fN2I8UkGGZt3M9Mjirm7o1L8zWOqaV02QM9gozkt8D7komOYcH6RND2thcPb/XV
	naaAdyNz+cRCM+NjbSqpeN3alNR+h5U8=
X-Gm-Gg: AZFdTZeL60Gd8XHAMntikQJzNASWfm7YoPYKl8ugGOXqVqnwxx4qpEx0GU9C81KCAeJ
	zlDwJ1i6QTi/lCdGwAXlYm51Ur0a923Vqrjb7ZYM+FAgRQa3hqzpGM97oOv03I5dYwhbxURK2+9
	7uw2emjqY/rK61uUmdbFaEjkqV8s54UAiZMaippYcRCP8lbj+pVUa3zTt31lKGflxdcOsrIe4jR
	k9+k2JmvxwyzML1GRZbgEOv+k6zl/KYDidXaLYkocgGnsms0s/ISbMHkwZMsbt0jDt45IDsxQ5k
	Q1fnYZT5bTFZa/6iuliTZ6hAH0IkkhUOYxV9VbLd28gXOmojL9F/sJm1FBb2ef4b2IVO7jIeYoS
	IXfUg2sWEGUn+z07lrSQo6VPWQstVy2ZgPU4AIa4kn1YfisJy6695CQfxYhN3lwS2kQiSHtssWQ
	e7rH0okBdU8mGMeW9+NOWjizk2yfu/iDyL01bietzlNAoPWTjv
X-Received: by 2002:a17:90b:3b47:b0:3b1:83d4:5d33 with SMTP id
 98e67ed59e1d1-3b41c99524bmr35688310a91.60.1796090398121; Mon, 30 Nov 2026
 17:59:58 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
In-Reply-To: <20261129-s2p-c01-v1-1-12c1ed41896f@mbzuai.ac.ae>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Tue, 1 Dec 2026 08:59:46 +0700
X-Gm-Features: Aa3M54rKYK2M60a5PZzbcrVH--v3feK2fLDU2bedZQmK3dba68Zihg6P0fzauTg
Message-ID: <CAABR9nGcv_uMJxw71jET6+B9kAEjc8otfi_21oRo=VyWcDp-AQ@mail.gmail.com>
Subject: Re: [PATCH] ASoC: Intel: atom: Fix double unlock in sst_register_dsp()
To: arina.kharlamova@mbzuai.ac.ae
Cc: Cezary Rojewski <cezary.rojewski@intel.com>, 
	Liam Girdwood <liam.r.girdwood@linux.intel.com>, 
	Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
	Bard Liao <yung-chuan.liao@linux.intel.com>, 
	Kai Vehmanen <kai.vehmanen@linux.intel.com>, 
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:27=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:
>
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> Commit 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
> replaced the mutex_lock()/mutex_unlock() pair in sst_register_dsp()
> with guard(mutex), but left the explicit mutex_unlock() on the -EEXIST
> path. When a DSP is already registered, sst_lock is now released twice:
> once by hand and once when the guard goes out of scope.
>
> Drop the explicit unlock and let the guard release the mutex.
>
> Fixes: 71c0f725d35d ("ASoC: Intel: atom: Use guard() for locking")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Thanks for the fix!

Acked-by: bui duc phuc <phucduc.bui@gmail.com>
