Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630547;
	b=j2/xB9YsAfLy0In/ZOyMYpT08YO3Jz4Cxls7dUcwCyQzGWCywtk3Dc/95lUdmCLKolgk
	 iDzASe8Ucy67vFOS9T9JutxC/bdZcIe09O+NC+FsulUblfC0WLsWPFGBcqcyrvELx7Kb3
	 Tkit4nrm9bsVOQHgLhjA4vQpEM6/EQBsuiwZsFSmw3FTgmkCexXuTspogTsRcCK7nxbg5
	 YzxSSflwLt2OKDk7/J053Wq9Rdj7y4DYze+3pdfXeLbfMhkZzJv+Nf3jpVpwJt7A5Y1t2
	 QbIYUWiIb3M4MNTZtJeUbIYG8nYSNGknOq8SGkN9hsiDmAG8cKaJw5EubD2t99Wdm2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
	b=uXZSS3hz+nfyUGHw5rWh71vrh7GdMn4Mh1TwW9bjPZFwOcXCjD94IEnJlR9uRFa6L0jQ
	 ObqDAkmp0zzxvQF4kXSOiA0tTXMyjNjecA0b3GehWO2ZedDaI69fsGhriC/EWELevOF8T
	 /nkDo1aII+gs1dHGrnPDuxuHkuYvz1twMHte8I8y+0xG0kTBOVQyMiBN9B28o/TiY7xzy
	 5Y9JjUeFs1TWnAyLYzDnYc0sc1oP4huwwQJvdEcCwpWtg6tziv+duWihQDBC92p+xhlwm
	 ndinbSHPHmm4FVELiUpDlPlXewEWMlVP+CZ/Ax+ydlyCqTL5JuvI3+aM+/h2lQ1gS/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZp+sEBV;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C68606A324
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 08:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C68606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZp+sEBV
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f045b921caso20188435ad.3
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 00:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630546; x=1797235346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
        b=YZp+sEBVx6tz2VxNYtGZY/MeAQQhrLMxS6pUKeg0XSIxzrTy4WfjjLEDXnOQwjWk4e
         VnB6YzZ/gSwbDbuuWwsQZuHMIjwNdNZ8VdSLnDK54UxU50wXPDobBFP7sEqrXx5BnWZa
         ffgi4qAYVW4x+z0A5A4Q4HWVvuf6vzHgsGOgksYHoGx6MzAw3PhGjGmcJIrKaVWFC20I
         jtSXftj684bro1WgXnJiBC7I0yb1MKBflx+X/M6eUN8UbqQymH1coFdxuT379v5nRi6e
         VcDRdR3WDdnRURgMYzVP5sPkWzY+MIqKfsQtYLKsdfYTc6KD6uisBtWXrUuBJJ8NS+3v
         tCFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630546; x=1797235346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KYV9xXWG61Co6pS6erfy2rfmDAtqmlqYfc0CvW/ezSA=;
        b=hr5Y66iLQ13zv/J6SzASVzXtMy0MpZnn/ybPqwshyWmWoDZOyTle19VNVRH1NlpoNk
         I46o+PTLPvzxbWae2PKa+QOPAy/QsrTCXh3/WcLZNEqCxNtdR5PO6FzhhRxbBogZO+ud
         2ucYddY31hAkGDpchhc7/CI5VLTJMAwj2Pt7v9Js5/jKRJd0IvQaaKYyhwgCqOVSNZmm
         4bcr+xJwHh9VK9/4LlXFGBSNnCtsD7z0EhLx9Ethw29Mp8UTkm0Nj24ztxEhLmGRv812
         X6YTNkXWayWDJgBgHt4o373PPEUIl+HsPyc6Z/1t6pRDMBxW2OYPqn3mPPfQMJnDydgG
         awTw==
X-Forwarded-Encrypted: i=1; AL+hErEDhbX51YqITXQuzGy2UuxqyGIxLjizERfTtKIMeyPISdEtthWsZnyKjYvWLf/K7K7a6jqXQMSc1AXQMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJQ/Mtfh0m1x4M2qdui5jOEj96YOIUaGpX8ow43kEeUQDYxQus
	q3q5m/l8QzOD7YfnKsbjmM9tJW6honqgIUgBP9s2sPhfnhG5T1faKTtO
X-Gm-Gg: AZFdTZeVQ2LdmaZ8Wt6g7VA2adYIhL+hlTI0KXF0aGfKlhXO+z92U7Oro8laBWygVso
	QVhAXVzU8J291QOL8xSjr//XvWnxP+4oQNqxzU1xWU7GKeIY0BiMe6H5aS2zsIHVh5G4JBt+08L
	fx474WeGB4cEJ3qMumwoQLwPdyisHmI2G/3xvLkN4PQDIa9CWUHSLRwNGFAIf6KEQ2ZhkFpB3Xj
	fZKNzRwGoDA2sstBjaO1s9RGb1tgIIGufLoW6Sp3PsnTBRADcKMcoD4X+HsDNWBwQoWhEj5D7Z5
	e4pqDrTBfCbbaaEK5qsdGzHV7SiP6FmdVr0szL+Djwp3+nB5a7L52FVJpI1aZ/t1KdK6z+k5n9p
	M6E0vIQwqBAgVyGrwSrPHozNK+e8K19RUFar2OuDxPeX3gUhrTCwQpiC4HX45rmBdHsPxZ898tH
	wuLjSpOpadEsGU+ZJ4WN7wTNhMhQDmhhY+k2VqVgOCiACKM7+e0k6O3HiJc+odQf2EVAXU6kwtz
	GZn27j9Rm6D7z6U2JuemSz4WKImLdA0bvEeXsD1gN51Hwvjq4Fy9e+miqDE/G7TqiZBFep8Mwqa
	f1Jnd281hZugS3idIxcjcR4TGiIjXpniEIAnOBJ6jzqS
X-Received: by 2002:a17:903:37ce:b0:2ed:38c0:332d with SMTP id d9443c01a7336-2f1ba159d31mr89220885ad.23.1796630546100;
        Mon, 07 Dec 2026 00:02:26 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm44858105ad.7.2026.12.07.00.02.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:02:25 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Harry Bit <idleassetsd@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Daniel Drake <drake@endlessm.com>,
	Katsuhiro Suzuki <katsuhiro@katsuster.net>,
	Matteo Martelli <matteomartelli3@gmail.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: dt-bindings: everest,es8316: add everest,es8336 compatible
Date: Mon,  7 Dec 2026 16:01:50 +0800
Message-ID: <20261207080218.22705-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261128034219.746038-1-idleassetsd@gmail.com>
References: <20261128034219.746038-1-idleassetsd@gmail.com>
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

Hi all,

Friendly ping on this binding patch.

Best regards,
Harry Bit
