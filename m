Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796965766;
	b=yJA1BRmmi6zxxIWAn3EwhaRSy9NtCaHnJXJKcAAgMRIsxS4IsWnjOGta4v+fbfsPhUp4
	 vn7NgdmvH5SdsfUJ23HGrcPKDspFbeyY7FvHNpTu70j/a1QzRpS5VAUCK2QtRZBHKnMwE
	 Qr5JvL/iXqjW8zP85qByvs/wJsIzfk1qiVaRe3rKxaerNB2OGHQF8nd2jas4lng3Oijmh
	 9oK1OGtDYWKTmKBTg3eiBWDyNg4icT1huDpspUwHKk/rMikYKAKBHOvSGoKG5enwxMJ/y
	 WHOfhKospMw2oI2jxIWvAJBPrbRPkaYtGlwe7P6zUbUXfkbGHqSXhNoOHc49IACc/0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
	b=5GwTHkPEObvW5eWN5F8BMQPhQKDz6VIcJ9GK9DqEAbNxMj7LJIW/6YOWkha3kvZMsks6
	 2ERnrGJa8hj9joa1E1DzoO9h1BB3vhpPqIOd5KITA5JKAIRs+z7iVX2XhhHf4NvCdJiIx
	 h2r/RvCHY1k0fKoVO1Y83miw/8idneG2Nw4XTLEr9XjK1EV0t/zTK4MvGQBj05yieyRvQ
	 g170dlRRjmYmcW1wdTRnrbg2T81MuhxluY3iCvHvQ/0rH3Nd1eHXSHajeW5AchlTBHDmz
	 LZf8wKVQSXRNjRvClVnYI9awiVyp1WNMztA9iQlaFllRf4icj3zKbMAdSQqzShL5xWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biPM+5XD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C2C606A325
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 05:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C2C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biPM+5XD
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso167526b3a.2
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 21:09:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796965765; cv=none;
        d=google.com; s=arc-20260327;
        b=Fm7fum+BxBo8zvdTanBfOTFlXvWaQnEyN38t6QDi2IdMIdzo8wEAmWnu+pDzg7SUaL
         NKj26zAz+dwxT6ojUaI4PG1yrp1csn4jXhi+nI4V/FlxQCzB2F736TRb4uZy0N6A3Xg4
         frSx6V0euXlomnKF//k+p4OQ5l1XDFhDSUNa1CYGeuENzReTny5OJSmtxDyxwxxrp2pz
         y+0fDG2734SetSnYe4UlAW0mg16TzGu0jjJdKnKU0hb8tG9YDNpDEtYlz+c7oz8tNuY8
         irMSRebnPCTdyuMtBGX0eJklFw2q5fa0Tnz1hn+HYctOH/kPy+onnY8+kNOVsyZkqgBs
         NBvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
        fh=j7qE0RlvzNR5Qm6xA4ehUDBqPqcz09gsE3Wa6zaxdUU=;
        b=J0O3GQAoROO2XmqJmpOKOg/nt8giKG8u277YtDzU5S679TLEZpjDkBwxTepvKj5rya
         9K2tTwR03WQ7I55JtAkm0FiGrMNJ7zCwMPjyuBJO6zWOO7gE5lL4eveExykBFPfKePxY
         BjIS4dEcDYq6V/GlDdmy7Upr6ZtFSKft7Ec8147b0Rtgl5vWeK8T0SA33R2hIa/3rYoy
         TKghvCc8lJw+REkzR8hhoBE9gT43MRWq3yUUdxzNMTf1IYjguSbVpWdIiMwXWSLFF8m0
         8/1AXnimI9jYcWTplngNLD6w+jUAjD1D3EGs8dCbMWNXZ3aq4ixAgKzmlo3PWHZw3ul5
         rksw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965765; x=1797570565; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
        b=biPM+5XDbgZaIk0kcW0ltoIrM6uk/IxtG94DuF4R9Z5l1ayWPcXoVmsx8iCrUNQmcn
         PE+AbVmeTmJ43mLYb0f7lnJ74fNQ9elVr5yM36+0JLdYgBDTXoEzmnc2SquboALuDCmu
         vxbhNIPIz8FVsM/8QBn3dZkBm+Bc227mfva+pMlDZlvKwDph+saQJVf075W/1DMF9RN7
         2ybARQB5rSGvRVoAyz7UoQzHRPxhPrs6FdJJ2HlF58Pw9t+3/N1SSnFxh/38PYZdppM2
         m2Gfrsj8WChG22Ew0eEt7kWt9qzCgkY/Car8wF45dNqziC/ZrZ/US905iH4rATd6FrYP
         o5PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965765; x=1797570565;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bhTSthAz+Eub4OtTz9ufQ32XIlnQLp99snNecKkIeBo=;
        b=LR9fsnIvmohhXFukbKOh9FLW8Ju3hFXK6hnL33GkYQNa4P3w87wxOitvoTNtuZGWqF
         wztcIULFLdOjJS8/6EBLktOtnynx4iWnWxJeYz2ZX8NcHJRk5FUuF0tZxSKsuVY/Lj0w
         jxF4mL2itq/9d7ZkW4bR4vAxK0wWWBzb0mj1L4xOYQWno+TeoQpwNcwLLmVIAhnKRCIn
         c/G7tQ5Tq4Nl3h75nJKOnN2oVusYhLJ6jXbrVKGHs2jrXLgH5M6C++jVqFKaxUKzHUxY
         5pNPwfn5hjAtItxg3XpEczn4PH53IfJes1zzCtBp6ATqhfyb5MDc+NLmDHD6yT8vX9HW
         zBEQ==
X-Gm-Message-State: AB4q+uHhpFP6IwbzSV9jQmjz4zRpeOutPA+tg8H1lg/oDzJ6Fk+asOFU
	tBL84FkpUNc27MwHsPTuqrtfYOtkY3e1JcxsqEEcw/pGSDgLw2jAqD9Xm6kXI7oLSD1MLrF+Hqj
	ZIHdKfadxGUXYlI9sq5t7yEpb6MGaprUvzA==
X-Gm-Gg: AZFdTZe/YbURNKW5G+vLKO3FAVe7Q6ZkKJJudad/22undv3iuMhj1YIceAzNe1ivM/d
	dRb5GAczVSxgN+pbrn1mJ4lHBfRhLxxdHR5b+9mjWnkmH0msnKQDBjEDDghXgyK6rH+pah/3eiO
	S/YeHrw5pQvEkR/X2YiRjmyJSz4Uq80JJP7YaD9dooAh4GYylOgjyDA6YsvKJJ9XqcstLVQpwVD
	yZ4q09PnbzdINQm8q3oZkfbLqyZDpu2xM7iWeWBPGli/Wa1pEr4xVfNp044lxGUX5+giFxJeAv7
	A98i/3q0ykRB6V9hZkyWmaRqgScBu9ScT5JVLVA4i/8M1NOv2E4JQLSUOGmvRSL9CbmnJzjSVOE
	35DKRcsIi5sJVgue6DFp+FCRa7oFXwYlkqGSENe8Jim61j+yEB14NUpHK8GEXdp1GVCixdB+QM2
	GvdF+Pc/q9D+z+fqODVY1mLapRoZm+kIkLSpRhYyENQT4Xt4g8nQ==
X-Received: by 2002:a17:90b:2e03:b0:3b3:b0f4:1bf5 with SMTP id
 98e67ed59e1d1-3b8ba801df0mr1167277a91.25.1796965765262; Thu, 10 Dec 2026
 21:09:25 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133851.1244-1-phucduc.bui@gmail.com> <20261209133851.1244-6-phucduc.bui@gmail.com>
 <sashiko-outbox-258864@kernel.org>
In-Reply-To: <sashiko-outbox-258864@kernel.org>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Fri, 11 Dec 2026 12:09:13 +0700
X-Gm-Features: Aa3M54r06LCD15c7KfHqI7KTH8zf46uLC-HddfpfF9a2XA_uj29J9ShLP961nP8
Message-ID: <CAABR9nGiJQsYH2MfJJmhFf0nQDo6st4EWDM1j=iS2x3aiqZQ9g@mail.gmail.com>
Subject: Re: [PATCH v3 5/6] ASoC: fsl_micfil: Use devm_pm_runtime_enable()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [Medium] ASoC: fsl_micfil: runtime suspend action registered after
>   shared IRQs
> --

Agreed.
IRQs are generally requested after runtime PM has been enabled.
I will update the code accordingly.
