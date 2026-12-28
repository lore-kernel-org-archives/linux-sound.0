Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453114;
	b=w2NZpj9nGh6CKBKCVb2yNKnapJHvNPEtRz5POZ7EO7hGvVwv8UmSCx+2Bkw/dbsM5UcN
	 zsfdYx9JrWKq6DUVxY6YPSm+CHjjp5KJVnfOWsY68TryzDggSSTjqqulg42WxX9thsxMt
	 SdoTHOKL8E3DR5aK5YNl3ev9XJPSJlbElcSLFw+RnpKit6Wyt5ssQGXdiKEwOshN+OiPc
	 SAqacFDnClvhw6AMI5jzgxaZdaJhfRRmFdhtNWYnKbOOUl0aXcnKPf4Fd1K5dcyG4pMsi
	 6oWdP7S/NkKbN4iiQ1os2pGurHGO7wgvIkKCGBK9Rm0XWEJZteCP5/EvnaeOXpQaeFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ov9Xr8Xyk0wW80qXB/rRY8YO2Yqrf6W+RM5xo0hnohc=;
	b=oJVKad4hn1c3QB0adZlRiqIfJMjD246yZTA8egayhsOBMsH4wYP6y+qGata/ZbxjZ2+a
	 AILGKP8AiPf6BLV4E/dfyYHbD+3tfeRJrvnG97f90JW6PWRkvb3kMg34pU61hemeOUe5w
	 GsB49Zy+cEfLr4fC0bStfqY6+IwnkkegQMvinnrZZ595PT3hH2XR2OIBk34aXOBFFFLnj
	 /wr5qYCqd9iIWcSw2PUWniaNqbfsAYhXGB37we4XpQR5yGoCNTGZrSfuqMuLXDCS/g191
	 0onbFjDdrzGBGRfvee5WJBmZte5kkgH5lzBEfh2LuG6oD3HvTEN+7LTe/bD7OgzTOkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LNpJ/wKR";
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1C2606A682
	for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 10:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1C2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNpJ/wKR
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4b4e4d13850so18856355e9.1
        for <linux-sound@vger.kernel.org>; Mon, 28 Dec 2026 02:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453113; x=1799057913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ov9Xr8Xyk0wW80qXB/rRY8YO2Yqrf6W+RM5xo0hnohc=;
        b=LNpJ/wKRYG/HrzVxW4JG2bqVRVNSAp/oxwUBqiMxNcFRSg6hdt9Y8BDIppOS1tycZ5
         dLvNW/oIrMQSb4M0MBcqGzE4mUZpfWU6lshoAtY49xcMHvzuA7XKAVH9dZe45UtDcK1o
         sC9r9tYucYOcbER8tHKYPeMDy3eXaApsvJ4u2x4SnMZ+S/885XQI6Hg4jHLN3D2GsOZH
         BstkcFGJLVMlDPQt8u5/p6+FIn2mvXcGZnI2ZXo+zmGTRY95xYCfVVdtWVSg6QfE18Dv
         UBFBrHdMz48vXenb2y3E5yBy6+KtRqs0Y2UsccEE1q2YGGicZAFoLvXPdlTIr9wgTY4+
         od+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453113; x=1799057913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ov9Xr8Xyk0wW80qXB/rRY8YO2Yqrf6W+RM5xo0hnohc=;
        b=evaG5nB+lm5NcsxTMP4IxFnKJk8hkP2HZbl2LEgKkNiQ66bjzLWoFevrYi4IGi3yE9
         wMpP14U/hbKV/Gt1Tp7R4F/fvGa+Cpq77rXiG2ugZ9wDo66Jz4ps3u1CTmtL2FFTWvTA
         8hY0CfKcy8LXUW4miZLEudWkk2+pc09zbhXAMlgVcWosCp0RrQObNECZ3YsUUuuh3sC9
         33H6W743IPGtkn7bC7naKdQQ6FaGACWTAp9NH/pp94im/rRD9Te9+oWs19y6NmwOMv0n
         CT8awIwf/v54a7+eKtzuBmVJJSkXvbecLGiKGvdwJALMC3habXks3wnNnY0GcRC99xUs
         7cOQ==
X-Forwarded-Encrypted: i=1; AL+hErFnEbxQBbXlFXozoj57LaGSWfraIenyTyfDcZll39/e0U6EctEM4OuDycumbIw8FNGuEytCOIvd8hlGxA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEsPb9/HrzUEmWVTpG4kqMCENfvqY0V40ION+zW+54Zl7LRCRlk
	FBygTfj0Jgavu9SET+4RbGzgRv3fOgumn7BFrLxfiZa7WpYiNgH7C5mQ
X-Gm-Gg: AZFdTZfI2orBUJYYZH7+reMLomVhS6EP3m2DWutiqbzBqwKyd2mGQPGsKo/KnGNXQBM
	QdK5t5XVgYgA7Kpa3SZo+awauKfEmR/OyPr2dsGR2AadoEXCZLWBgRaI1w8TwYeDLNlHks1ScrR
	eghgO+Ru7qyogmIxMYuH+lQnGyMNH5CX6AAHutQhR78iON/Ay1eROFpDUiT94SK5ikk3SZ2Kdzm
	58NO+nLr2dSFzvhj3uT97qK6016nkEPzmS+TZ/Y/HcgQ0HHnefjfhwAdAhuAt0ukDdXdnYUD93e
	WJN9LDld0i3Qf41Zk7XOPL0tc/5VpKPmJNHppDEJL91gA8cCKPIFmB7d00hCCjsrBRshtb8VIM/
	EjBGKTkbCQlbFnXbea/eT8JRPH8QWjkdXxobTj3FGyUsutX2oM2D3ShTqfJTNmW5i9u9KEn7Y9K
	lcNY0FYDNdwTRxcjdLh8TU7sz7+Cdmc7WqybKL3akdw0be1FnU6Z9vdzta4N79xQ1kt7GFJFpwK
	le47izrIGI02Ob3YIyiNyrbCuzy+efS00kEI/1tPh0i+ccAU0BpQD11078us0oHjW9tW8DYFs3A
	K6AGjV/I/Apaoe/mrB61r3tV8L5hZZFsmTTOS70oVQy7g6F3GtMenY/6oIb35d7j8fZL3djrpXT
	mHsh/Td8J153VYXdS8bM//IqOvnoiHb3Hg3vQSHXMizns7pTSjT5G3A==
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr290658555e9.29.1798453112785;
        Mon, 28 Dec 2026 02:18:32 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm720097205e9.0.2026.12.28.02.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:18:31 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: zhangyi@everest-semi.com,
	broonie@kernel.org
Cc: lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] ASoC: codecs: ES8389: keep the pin pulls on power-down
Date: Mon, 28 Dec 2026 12:18:29 +0200
Message-ID: <20261228101829.3795559-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <03df01dd96b0$ff868780$fe939680$@everest-semi.com>
References: <03df01dd96b0$ff868780$fe939680$@everest-semi.com>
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

On Mon, 28 Dec 2026, zhangyi wrote:
> I checked with the designer, and you can change the ES8389_PULL_DOWN setting
> to 0x10.
> This won't cause any other issues.

That works, thanks for checking!

With 0x10 instead of 0x00 on power-down the codec stays at its address
here, also after a reboot. With 0x00 it still moves every time.

I'll send a v3 with that.

Alexander
