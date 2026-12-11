Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965705;
	b=GikwSEYJofSx5CcpNS5apChYvvYA44Wk9i/0YF9/wruX8WE1T4KIIPXN+LyrcNr7yMX1
	 6jK8E6IA0u0173jCojbS+V9W1fdH2H4NTj8Gp/UWn9Xuyp+vWj/9SpNdp/XHbC3ItkgW0
	 JRNVoaKQmORpsTQPocvEn5+y7T6sANOwpt6LdFjcCCrwIk5fkgyRXxDZxNbaPJBfvz215
	 hEbhxMlS2wml03HvpLWvFRJo+DSS4OK2Cxo89Px1Gy7RWGfYm8jP/oXJYhyrHt25eB0Un
	 QU5vqwsAW+4SsCFLgMw/C+QfraDGai8PiGlZg1zQzCx9+NcBvsgd1BMd9OrlQATdTXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
	b=kxiqjqQZRkEeAKYUUZR7IF1S8Bm10v2xECu/x8vE9pILeNv2arzM2tWPZ3vNX4DvNYtJ
	 vl2xRSJ8lcc7PZ5p33TZr3k98cNYbVk+tHJrMCD8zVDx61q1gvrs1zww59NDPXIcGfCsr
	 roSsnFY/9xZ1WLixHzSQWHYy1xfBDWXWko/ZP7jz3mFwTKwVCUk2OLoLsWVzohub1ksvD
	 rnN1crK34EbpDhpvAhOmx+6JJKNpl8aVBDKfbJEdEEXq8MR+ZWuQJbTxPfrSGuqIxBmUm
	 mhGbZWgaGXCNKQBsXuaOvxsFN7FO5AcLE969z1jVJ9Re2Z8bYgYdRo3261KH9zbFmkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfGL65Y0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E992606A32F
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 05:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E992606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfGL65Y0
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f3f8e00920so1530235ad.1
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 21:08:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796965704; cv=none;
        d=google.com; s=arc-20260327;
        b=g1VZ66v2ra3qdx7NVkT0yfj7MF6+ob8MG9hvAvTR0l1ipUVO0WNp1wHl+EPn/IkJ2q
         aYtLQCRD6SWKIOdh8ESW25RTv/Ujyp+ehuBoOfSkw+1wrMMOGvEXsEmCmwZLRRTk8vdS
         ZfJYujT2hTMQvMANmyy8VFgbtCU7i6CvyKxKjobdXgeLw75rnqg48UspCusCUhDSKaIp
         3Hicopc1JSx0Tf5QYwaRwLj0rTSQggPzvHNqyJHQEF8ukMo09VM+1AKmIJA/d/idpCat
         csMR1Fp3GoZw2IhgW3w5VUgfO421UfhG5N7m3Kzc8VY2MH70ncEmm6u9TkI49jmg7kOG
         ChxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=Yq6yvsCbSE5IbFujy5hlGQFCYNNJW9AKjIfLI92GwqoKzCTImp/rz/tKN/A0TlW0E7
         aiKDSBGcWoYX1ODq1hjoJBWN+weyml5GgvQ+krTOHWMURBZsZgYYs+FCGPR/U9uiy8rM
         FscuLr+xkGYEc0gnUPB8YDFguPr6FHwFsOdtOjAwuAeseLwhpp75viPwpCY3tAy4Y5U8
         y9xWAZbSyB4NgMA4i/LtiuU3jWnvvt8c1CNLJD/rtJhAzOSyaC3u0vcm8cOqu/yHaa86
         YuvntOEMScSBPL+Di94N4n1jndk/N7QslO+4L3F2w8T+3PEQzHXY9TUxfxx/4C6NvloE
         e4yA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965704; x=1797570504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
        b=zfGL65Y0JZA0XmpvKjqFsOKBoyF8vfGWnQjmfQSG8jsZ04so4yYLOg9Go3dtIROE0z
         DxkcEoGj8Baonq8zypHXtK/z8fk9nWX5DTExlveZm4qJIr/A8PJh+k6nznPHevP0Bhys
         Co8Pg+cTP5V/pNh2ocHvFzdaVKmeL4IoaVnFdyLi369jnsrOZKHcy6P+EQm4bucpafj6
         Aw5LqbmoYLvdQNAzeQLPWdcTRFuLTjD8/BMw2o0DwlmpqbrIS+GnegsJMceG2J8NAOoo
         HW77AMUTSOqmAbAfdm6gWxVzY5POBD6iggXug8HYO+lGCMpUJF5vOIeNS46DUVUp1bjP
         CmcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965704; x=1797570504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3QMAffRkBTnLAYvnn2dXiENc+y8Ej/H7KPAZTauFLTY=;
        b=OlfP01CF/zoHOCL/yP+n3a01cM4lot0Bq2rAH305zOIBiSGgApWDO8O3MObuP4Nk68
         0B+YNoOOhfIN1zon58gNq6+QJITmOXQH3Dx8GcIgJOO8mn9ant6BJq782MGKye9gMBh6
         xuv4XSD3zl6P7Z8WKnUFt4e0bxo87aVlsYqfrZnhcs1BKUc+pMv2cNm78AA3cXDA6dGW
         J4qE2zwD3Z5MXSgMq5v7l33ErPMcvrClo6hE/0NGYg8iqfbvdSWyvX4OW+M4AwK/mXmZ
         ItEZHyafm39ceH2xX0sVgjJoHAupXdmO/M8XYvgKfJzVcioZbT3oZmkW7tn1NEhFLpSB
         B7Vg==
X-Gm-Message-State: AB4q+uHkdeqpArChPGidncNUjE9mBOqvRvIjKsAyoF2jX8XD0VyynvfR
	g4ZloQlHOGgHtoOJxOlUSmuz/DdZrVOxKtN5EvCcR2JkcMeUplHY5EbkZ9w9WbKdz470x5YToMH
	mmj4VMGZnV8n9syA69zzHvyyd2b7RhGU=
X-Gm-Gg: AZFdTZd2xNObrMYFChMAKuGa3PDzM211iGMpe6lcWCjufwD9SAzVTXPJ9mmBBS3Aamq
	FJrr4LNtGYSpBz002T/p3YHBSB144MY3Xk63EfB4ZrTWILeVX4HbONBTBOB26pKmJ1FblTv9ahg
	YArgZy+JqviqFNPOvnsoe57c/ammPfGTz+n3nlzsrUZLHPVpirtJHWnpjyXqaiz4UfUXZbQJWFY
	alFtDmBv2XNvX94eZcPEozZWedHWUyVzDC9MD+kdAST2eMG85oifX5/f5KehjFUevBYfv91ETg3
	q5vaTngcw25FAADW+IQBadXoI/5U5lO+c0JAihTAb/VC3bNiZwR1ILntu2zabhv0LVY5rP6aQVm
	jwlkicxrMmwxma2rDrlky8WiWhOswxenyxLjk1xSkUig4ssgmjsCTzl2/7eSw9Cb6L8spSQxAj+
	S0LvjYeiWCoYkJyEY7yM18A4udgdbN8nb8qaXdLi+ZQnYcPwbhGw==
X-Received: by 2002:a17:902:e848:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f486bcc5d4mr1798845ad.42.1796965704285; Thu, 10 Dec 2026
 21:08:24 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133851.1244-1-phucduc.bui@gmail.com> <20261209133851.1244-4-phucduc.bui@gmail.com>
 <sashiko-outbox-258856@kernel.org>
In-Reply-To: <sashiko-outbox-258856@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 12:08:12 +0700
X-Gm-Features: Aa3M54oflC4Ki2KvfKET5O40H8xpw8Kji-mL4UA3hcWBvZ7bC7trztud_-EJN5k
Message-ID: <CAABR9nFQt6KfoQuPS24_xm+v5yvFQrrvLriuw4byaoPmEraA8g@mail.gmail.com>
Subject: Re: [PATCH v3 3/6] ASoC: fsl_micfil: Fix clock leak on remove with CONFIG_PM=n
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> [Severity: Medium]
> Can calling fsl_micfil_runtime_suspend() here double disable micfil->mclk
> and gate clocks while the ASoC component and shared IRQs are still active?
>
>
> Commit "ASoC: fsl_micfil: Use devm_pm_runtime_enable()" later fixes the
> component and PCM teardown order, though this patch still breaks
> bisection and standalone backports.
>

This issue is already addressed by patch 5 "ASoC: fsl_micfil: Use
devm_pm_runtime_enable()",
so I will fold this fix into patch 5.
