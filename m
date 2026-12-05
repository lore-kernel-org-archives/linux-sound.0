Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466947;
	b=M2oPzquCa70OxlVNZ7PHdhGhh/aGVD1HARsUzAKSz5nLgkpxDiw40eW5QCo08+eKhGLC
	 Wue5aXMv+06p5frylUyqh0fX156KARHsc+lC3l6g1hZivbfGmb3FUdlCxAWMadPJlb7a5
	 hM+tOAbH+hAxamrz6HDJtkyNVrMnkCfxv/btNX0uuCgjzxoXyltanvt4EHwYGAmd8bPQQ
	 leTM5B2b3jaJZWlfVKhgqA4vwzTELwn1lGI52MPuPke8xY49iTEj7pA6xZ81ltmKi48/3
	 GwSmgzOPGFcoFfUki2TtT02QV9mZN+H1KxjlW8YDYasILHQn9VKgqY1jUzLzTiBca9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
	b=hJ0xqsc2UEBdUOSvga8TE3xqI9QSJaxXTEv3LFsTT1gQQVJVQK41Nr6zrk9t3AiVNMbC
	 aJuG4UmmruVqUDPqR2VAnZCE8espLRRK3SKjWyx1ms3RTvins9L9IUvGYNtjZHVNW4tWT
	 J6M9s2dXvweyhTJjfBFXSVFoOU5QR8Xu497ltKTcbUHxKpgkXi6WrFEKljU0GEj/Zsf6u
	 j3szgJ1iszyRS+pvluBD+rxgphrNbUK/U9bNgUi2u4x8ttdlAXhzgkIsB3gFV8q2PFprr
	 0dFjb30uaFf6BY02qWY4n5jZn8K4j0fQc3tbgQejKezoES1leLXKbM9hNbmaJ+e1t0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avTAEQFf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8D5606A32F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 10:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8D5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avTAEQFf
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso735003b3a.2
        for <linux-sound@vger.kernel.org>; Sat, 05 Dec 2026 02:35:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466947; cv=none;
        d=google.com; s=arc-20260327;
        b=fjuk4yoIuTdgkqjUOUL0/us21DlIjGSLmcGtR421E8HQ3SvHtXxrbHGN2kbv5WkaWh
         /oAshOAp4lGZS7bWRq0Ynrki0mXxdutXxaxr9JrNOMh9po4ePW1H0+yfXBOXVjL3GSN3
         1tpYP9HGGp8wm/B/GazOcThBIVbgdpBFKHb0apMfN/qnUj8RtBHQ6vG/UOtSEbBmSKRL
         96IMRKo35xDl2Sb4KTMfSmu6S5v0cofITq6Glb2b/IJ2YnMx3j6L7amHW1mu0XjCyiGe
         Yo7V2rKucXALpG0aOwfcNNxIhybKoRt0S/xJf3wPt0Waa7tl/X9CTErR1RcXCxKfHi2Y
         cvOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
        fh=EB/WoSBlH+7dScy8O38YnimlwsVmcMOEgyE4jam8DdQ=;
        b=lZ93J6oBRXiGMS0L+aqvKP0DS7xFD4fRBizzQlKQcQMj67NFbolPVfX1JL3BPPF2qU
         NhF24bV8BkGNLrAoZBxRUUxHAsA6nMYdEjvzq9S/XQHcXvKCTBYS150wg6rzm8AIHNWu
         1WmmCf5ZNOf51ACoNpnSGt3G8J4YSWGt1IEiHYvPUAf50w8E69rLvzY1fdN7eE3ASTXy
         9b2+k2lez/0ef3jrBMMLUKj1GhUISbVUyzOqJIgIzTlNk/c5Qm847gjZl7y92dcGtf/w
         fytKHIF//HBA5JCW/JlJsz4csbg86W2ZseNxwoOCFT5w3LtcCkJzzWmfI+ywDkpOE+QR
         MzMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466947; x=1797071747; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
        b=avTAEQFfCsWCPlTOUHauapTxuVQBRlcmxCUcfJLol9cOvheJhpo5h67k157afjgmNe
         gFQKwYQ2+pqYUs/qmBTBV6qPdu7CqcDzRkp7OP43LQjI7WFElOKMM0zdsLjS9/5kRDg6
         wPAjAVR6XTSGOLzoTHTHSRxQnU8YnwKyhxW85l2F93KNNoZK0RwYiR4sOo3Zc2BDruGz
         Hio5sJAFOM+Jstufb2eYT/BTlmEy3MFvA9lNW5HlbdfjdCokqNnod7Tr3hAmhs1UIcD0
         Ipmr+looz0IE8Rtb+/Y1ds4WZcGsE1bKkNrOSBzWg/Q5p7JEk8quF6jjDlhlZDZV+L7h
         qGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466947; x=1797071747;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ruxRqtgdRXJhEuNaXAYGFQ9f7yYVzjHz1hc2WW3kyi8=;
        b=HBN5ouPqBKP8jH9HN4LkklpY0OVgH79FWOAXWw3J01bujr8QLqV9PO3XXaXANyq97r
         r0IdnrnFnTY0d33jVFkNiTBnZOI8zmEu/JQAkDSx7xmIcy/wld0imtSjEFX/pCS3E5/Q
         MP4MorqlR2tlwn9KJRPB+AEdX5VqQa0tAbCTEpt1/Mo63VLWzA24gB14B3m79ZYoll3B
         DfnsuILBldjgQZXphq+lzTybBsSYKfkJRKaayH2INpevmueUo8iiZFAvsU1heSFVjCaz
         tEZgp9N18TBhefxxov+M4FuhMrcV0JiCKNZk0bfBN9i7LX3tZGETyu3OgaVyRt04esqL
         ZWTQ==
X-Forwarded-Encrypted: i=1; AL+hErHGA8jRd68TFF83ZqszNCBoHBN5567nE91Jd1nY628tq4QO0HO947vEyVzjftQHDgialX/taq3fF+48hg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9UONbfdQxe406hgG5CteZX54kr1lk3vF6fjKZAT5agDxLsw88r
	PDNjPnSO7ihYLehyiQL5/M2ISa9d6zbFD9wpwT8q39su4vI3XqUPmMRd8Mn3niXDTpURhbOxAyp
	vwqEZ1MyvvyFcY/wPlOiOkdZXGcNyn9mZVIPB
X-Gm-Gg: AZFdTZfW/Xio/190t5IhMVZWDewalgkyfVpKH5fd6LjqH859Z0iUziAlWXJ/peTyCLv
	nlAeKhvpmB0oKk28897wyng9/PpYvLNOZbkyO9YotpSDBZzTFy+kaD1t8Fniazj2I4bIQ+c3Bxb
	cy7IUdMQz/KXvHb0TYb4hJgv0EFYMRJQlxPQ7LgXX3tqOhTIwaYLH6tzZi2rn2gOJJphXUbeQMf
	JcEK0/5aHY41VI8C6UzJ9aWKD4ckjTIM+k29iNpKEIQ8+ctr5vv5RoUbxi2a1GBR54u85V7Kdfh
	/hZUePQIL5Kim7MxFxPYhsjsEc7FpoW5l9td+lvddJhE9NeZBHqZnLRl/UL52qALmY4dIPASOTr
	fjxv47bCyMDvBw6Azk2yzBaR1gnF6QBvDN3WWy/5emG/S5aBNllxPnAO6OecsLOJ6Wku6yjhAQ4
	JCpUTy2tjicvtR5Vk2HFrDSd+Vmzi9auYKX1+deJP4mWzs07g9pzrdCye6jJtFogu0pslMMEG0K
	Q==
X-Received: by 2002:a05:6a00:3005:b0:8a0:f375:d1c0 with SMTP id
 d2e1a72fcca58-8de2dd04a4bmr3400395b3a.33.1796466946822; Sat, 05 Dec 2026
 02:35:46 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111644.63432-1-phucduc.bui@gmail.com> <22187d85-6d93-4ed6-ae57-93690688de50@amd.com>
In-Reply-To: <22187d85-6d93-4ed6-ae57-93690688de50@amd.com>
From: Bui Duc Phuc <phucduc.bui@gmail.com>
Date: Sat, 5 Dec 2026 17:35:35 +0700
X-Gm-Features: Aa3M54pB5Mx0FnTP-I46Vz8HJTZXcwiUICyYop7sIFGi33jfBOP2jhTqyFB_GdM
Message-ID: <CAABR9nFR-HK=CvxKHGtY-3gUnJWf6WDcy9RkjrSj79jVhW=gJw@mail.gmail.com>
Subject: Re: [PATCH v2 0/9] ASoC: amd: Use devm_pm_runtime_enable()
To: Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Mark Brown <broonie@kernel.org>, Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kees Cook <kees+treewide@kernel.org>, 
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, wangdicheng <wangdicheng@kylinos.cn>, 
	Chris Bainbridge <chris.bainbridge@gmail.com>, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Syed,

> Please address the comments from Sashiko and post a new revision.
> We'll revision the updated patch from the AMD side.

Thanks, I'll go through the Sashiko comments carefully and send a new
revision.

Best regards,
Phuc
