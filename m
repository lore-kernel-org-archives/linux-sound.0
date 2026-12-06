Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559155;
	b=CK1FbIfcnrSyRlYSZZXDWdWK0WkvaKvnRw3P7rbQ+k94L62XoR2+WxEApjRk8mb3V7O4
	 j/9tIr/GChQ3MECQkeRHYgAL8lepzl7gxmm5fJ0fLJmCmohWUiRwmPNaTH2weqjO/35O3
	 uDRsgtvcdbp9MEV8Xw9Z74m1P91GHgbi6fmpbPZUTGS+AdVC6b2cPoth12sp3d/XjkLbn
	 7zXA7YmjNqdx0enWypu0VjIIlSGL2fdj0FJ/fVM8cOyLdjSZ+m9HGs0M1c77USrdhhbLr
	 xGUl2QwojwQ2nLmZvgUoZnnU1IirzvoIFwkNSrFR9vFCVKlQcgJYPNknENbw97/6ZpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
	b=PzReN0Xm2n3CbEjkclfJ5ryhPUiZJa00/8F0DAgEPj3T0Tl3ZQbu2B9Mx7JRGoueUyzu
	 ZbHiiC2mmbsJtp4aq0TCWXnEnBMWtQusIfxZlDrLB7028fGd5qTTP4H7Xy6YcIptNm1mO
	 HvnmmZvOHnRXgJMZ9SLaCliON06vFP14khdGrKvp1XJ6JC8RDyQnJi56g1+9HMHJGe+lR
	 qtIn60gOivtezEr9VEjqJ6JAHrAw6BodCaIny50xnbg2psRl5VBsLqhaQ1xc1r+ieYoZL
	 tvgpqCI2CRMVmUlVowtbX6Xi91u50q0HeQjg/uK8phN3SM5bIlJEYRW4r9U83nYNV6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTkaIdF2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2302606A322
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 12:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2302606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rTkaIdF2
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so82535e87.3
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 04:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559153; cv=none;
        d=google.com; s=arc-20260327;
        b=SJu9eoSdhtDoKVPvoZyZLUrgs8Cyz50m8r5TgtA2fKwODZnv03W/yXB0qI2PqiHwpu
         Ue0xPee/MZMUzp/qE5OCE8dWhL+64tWEfhx5RSxI2c3MqTI4ya62qKS+H0Kh97a5F5OG
         JgdSahcJJZZj8LMpeX52pX/KnJOoKB5Jgs/kl1bP+FtoZK208n2gAdelrgODWNNfi+Vp
         3KHL7xMNHKonZLNfmXU0IjCycQvB7cmxCXlbPTRwCIaoZOLImhx2BtO5LI0IVYWYoYUs
         0j8ckAby67hbli/D+NRnG3AcrfVbyC2Ub0WJ1zZjf7sXxUBmr6PgSutebqaAY1HrMrHD
         u2QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        fh=lZI58jszpItrKB8UiI1kHmUTMmRLxdJeKpbkislHPN8=;
        b=WxvW0uk6rlKLOXGdWUhZ2KMqASgacBP1Y9yTt4b6joz0xcyz+p17QIUjPTcFC1gh/A
         i2R5dE+bvqvah6kCcfZMRaMAzp7O3AcNvHt63tTSDNtbBZg1KW+aeG4xv1QN+fJqYAOQ
         VCodalTYB2dNTbJP2uZRmatK0BfwLGP3JDgn0OuChL+6wBEh8wKxsvd0LA+1eo8h5JGC
         YjjeXlqzeKPK9BHwHxuWgQR4vCZWcEOVgqvOUgeGBccMSOMXdacsAKPGfETGiqM3682E
         Fp9wbHRz5tDKXgD3xSF0GRHrWSm+gKevMCXyN+sFidFhtm3Z0//+0JKDm7NLoj1mZksI
         vmSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559153; x=1797163953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=rTkaIdF2Rahq2CQbyBmgRS/MRoc8SyBL2Pq/zfW70U1tnqv8av81F8rT8+NE0xKSgd
         3v+AqjbJJurWbIxzRYAes7bXYqfbSz1g5G8jdph7gkdi8Lial2dq1UXcX+RF3Pk+8017
         tnuYg5UFiFNv1lSQw8O1qnQOtUydSuI7goOmysGHj4m1DNLyPQt7vATSo7bcw3mJCPF8
         FU0FrYA9dInsxdfiffjxROhaCGiNUlcx/iHtKn2q2Q5z1xw4FQdV4CbrixU/yYRuK7mW
         eC58wA+3VSXN3ZzmeGDhRvKqAs4OqN/FqD4tF0hIXhi+60O0BWRtZP4cJSkxmGVjYfzX
         Yicw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559153; x=1797163953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qoh946x6mBHx3ZEORqbJZKHZ69Qnfqv3JE3An/LLH/g=;
        b=SDa7OCv6fw1oZyXkTGN2KoLi9ucF5BFhTjifVDBp9beuBb+Wh+5Q/5GY94la1imWRu
         91fhQm2mZcqA+hvdXNi05ZuPpzzJovjPawG//yscF5EAk9zpPNdHiHwumdxOBi42UAhL
         ho9Ff+fg99FEtx9+Vr5kPEK53854UnEoyBh0L4YSCtvDgiMo0dEUDfyy8g0oowQR428p
         gqzDxzh2W6tvv7rggr0tb9wc/8Zr70GwmnTLgw+nw3kcItBtAs6tAnFGlkkjJ0Kcz3up
         /JrNFR2RrmNYNNRb1511vqv9GTlTxMTcM6QipOjiOq1iDYN/q8qbucpAD8ucgbGaciQn
         IjaQ==
X-Forwarded-Encrypted: i=1; AL+hErHOu/BAaGC0MzA4vxpXw5UFI24Go1Zc4Eauyik+KFeQtgOiXKNoHUjAMflB0kFFmt64PHarufQ+z2HSMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQfCefqvz39ECU9MrpKISuwPNYJE0cYiJa5bRsEq1pC8wGH5G8
	SgfQeU+k3QSvmseHZwSqM0l5XZLOMsX4ovtDAreXDwbJVQCqcJUqJSMt8Gx7py7x4kgwmfXi9wO
	/II4KwNYw74+aAZvsPBB4Dk9XIms7lIY=
X-Gm-Gg: AZFdTZfVgZeAN2AIigiJnay18a3/t50et5pBVniA1JAMW7TsJrAhx5Q2DwhoneQFeo+
	/FmpgCOPKwmywVvNgOH3FHc56+igsBsEybm3DNAfy9XIf0hMmSdUkSFpCZcKzydt0WPZFZ7vRcA
	yXmhvAILmdPd9mL0Ob1HIOeGpos0GKK7rY0J1055yWo9heDmhCTq/SbGnbodJUmcqF8aPUkGDNY
	F/1cyviRI/NHdrE1/Te6GPnvNcVSYTc+He48RLuvKvJB3DDz6mxn+m+AA3XZX0sdfvQyUtl6nY4
	1Fw3w1kmWA7K5TY6aW88y78dwGZaM1tAk8+I2AVXiDH/Y2HWi7PCe6Pmsabojvb2YHdR+8+XzUf
	RPSDnPZ0bmIWIZ4oGN8hLKD7xb3cmzPeTU2mqVfD84neUFyQuk4GtbEzM
X-Received: by 2002:a05:6512:110c:b0:5c1:4f6f:564c with SMTP id
 2adb3069b0e04-5c3861ae785mr1676968e87.39.1796559152965; Sun, 06 Dec 2026
 04:12:32 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
 <20261129-regmap-kunit-val-bits-v3-1-499917221d04@gmail.com> <axE-k8qzXfr0lCP8@ashevche-desk.local>
In-Reply-To: <axE-k8qzXfr0lCP8@ashevche-desk.local>
From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Date: Sun, 6 Dec 2026 12:12:21 +0000
X-Gm-Features: Aa3M54rJsQ8skXgr4LHUUnchxyA_Bh6cSZVY2e2ZUE02-vwUixWFZ045rV2EMio
Message-ID: <CAJsKa+5ub9gvgXt+K-kT7-MuvGLCAWhs4OC4dQqYHQMCkSdXLA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] ASoC: codecs: nau8360: set val_bits to the widest
 register size
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Mark Brown <broonie@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-sound@vger.kernel.org, 
	Neo Chang <YLCHANG2@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 10:04, Andy Shevchenko
<andriy.shevchenko@intel.com> wrote:
> I was asking last round (and sorry if I don't remember the answer) if we can
> use val_bits == 0 in this case like other custom cases use?

val_bits == 0 would work for the writes, but the users I found that
leave it at 0 (ad4130, ad4170-4, phy-cadence-sierra) have no cache,
while nau8360 uses a maple cache. With val_bits == 0, cache_word_size
and val_bytes become 0: the debugfs registers file prints the values
with a width of 2 * val_bytes, so they would disappear from the dump,
and regcache_get_val()/regcache_set_val() BUG() on a word size of 0.
nau8360 does not reach those today since it has no raw bus, but it
seems fragile, so I would prefer to keep val_bits = 32, the size of the
widest register.

Best regards,
Raffaele
