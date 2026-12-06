Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562525;
	b=nUEiGJ7FZ1zqVTclMeU8zrGjU0nRo7dwCwCmIUW7zBpiD57kzj7XN7cAH9P+EI0wNBuk
	 hH3jbUvyD1KmCuyZJwUnBa76dFXEWl3XdZhsBJU35+/VkXzvOsZe27OHMyF62nx7Qprh6
	 wpX9pOpRONt68wp5hIiIPy13TkiTd1WYP0QDZJF8BIZlrKiZb8VD5qxeRO4TW+1wLbeJY
	 9S8GUUJNah/2+kwykGvTcf3/MEuJSeMqoC/k/ay/MbSadajdoM8Okd1nr2mH+5vbjSfet
	 RctJ3pub9/1FMkfhcrixY0/iE9zUrg2v54Gs22sF6JIupTf6pe99q9viwkfQGLU6OXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	b=Xxl/jpMybHafF3N1OCRCCGKWekVfPPtPZ7TF8JMrc8wx5fdR0mQv/8zvXjhZZcmo4b1N
	 OvOaRD6nDmsW8XgfQvHHCLVU9wsDa5ibPBwOJdXibdRjZGmWx/4WJAagG6FTvKln5TxaM
	 A8uEzeXCuDcIKqhDZkWsRsN6XutVBMI38YHEiKSA9qk062pLOn8KvjLDYoIEyddDSzzF/
	 +KI69wZkMOJme4E3zVeQPH7LTGfSHAjn/yUYxyoD2edesqtqi+D/gQHGwZ8QF0nF5ZzDX
	 b548YzF5w+bGK/9kqIxq0DY/LTU/gZAflCatfA566AaygKYULkfQP9DrYw8IgvW+6bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0wkErku;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB09606A33C
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 13:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB09606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m0wkErku
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso3627180eec.1
        for <linux-sound@vger.kernel.org>; Sun, 06 Dec 2026 05:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796562524; x=1797167324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=m0wkErkuwq0P8OuUTrFutKQ0LDeFuIaWtxVuTXYbbBGN2zAapCm9f8CoKqSwK9HMCg
         gKRtTm5Pp8ombRbJpmxOp7bHKFv+3r18J702gmpCd97DKPqnK628TbrXfVOvmgAE0Qeg
         wLnh2lnBnjyLXIm26mpD0oqoAQLbWeM9uHgFrMCiKQv29pQWpvyJ2rX6nbXY416RXCoQ
         q8W8yfiQO9pkh1UWY1lZqX/tzcqUU6vxmIzJDBmubtT67ZPJSH+PP8Q5T43+zeJJsexr
         7PKwD/YA17wXrwx+CLiqSRPaynaemSFCmezzkwEXc0YFQNVUuGBRU3IH41KjOkNQzbKR
         g1Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562524; x=1797167324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=BPuzckxu8BuaMhOlp9OrESmxmWFat5TqLms/wRZl3mQyuFbTVlzb5Vu5yVPx3PyvhL
         q9Cx5noNnuwc4gd78NhB7otwuOoB8h7vDhWCwVcVqgbrygEFyTt020MYqpAJFIxyTD70
         0M9OTZ1byy9N64Pg8KI8fWreQW+J22UDjOqJTSBe8pHJAntU1Rt5SwwVHqDa4uPvFSPn
         L0arIHKwPhCA0HDNoyeb7D6WR9E3atUT3hjJtf4KRFE7izZkLp8LIKrz0RSeWVKYmt2D
         K4hoag5zj57zhdxWS9zLfPCdo80pURH49HYlQ7FlNyCmyi077f2+0V5ok3cNP9Odvrih
         MqyA==
X-Forwarded-Encrypted: i=1; AL+hErGgJB0mXdwLy1iZ7qTKJfsMIya4/pXK1keIDxSRhZxFjFTxCUi8aJ09ktBXpGIsV/ridGh3HyZBqukJIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQxlQ7Vd2w+bM9FPxcQlA429itxJmm1X8rGFarNJQbvap3bGo4
	fs7rLUaiJaqEqTygzGUeayHVmM9h5Da3IoGw3kjjOpheL003e4dMqX+s
X-Gm-Gg: AZFdTZd6XvGLYVmD7XOCU9wpHHGNDXhaanXK4B9rR3zaiq54rGHQjqeaZD9PK9910Ew
	8m9sdidMYrHNly6lpujXymFHK1v3e2dQf3n8HDgPdFEvqV7Yy2e7RoZF2xwBmn6dVGE839y3zHu
	qEUuQWyOY+k5DlWIzFNed9Bb64DY9oXmtTymRDZwcygn540UsPhbuFPSo4y4k60EUjQjvIxJU7U
	hPQLFWI3TcRYaxb0qj0fhKrIhLntHhqauXzrNywayrVJVHjMzvtLP0pzs+0PaVSm1Prr9NQ+m9i
	vGnJ5M9y2wqgRXQ9i89cEWO8km9wzPpaTYDRCERDZPd9Xnaqgds8VUE0qyCA32auooAn8BSVBn6
	lkYaY0udLfs2XGSKdvOsRAsw7YWIMMQw4amVWqCYtWQqEKmZJ3DT+9GD/UkZEaOxaTmR5pvbqQj
	eN3JgjBCsZcU2Q6q8lKCQ8w/p7RlOiODu0KYUl5B5v8iY1EVW/f7GqiO+06sVq+PJE1fdD4hMrl
	N38UQXvYENciuq7XKJuDlT6Tx4FRX6AHrP5gCnsOn5hJap1OPaU0TIyQDF3W9oeufPh7XeH2J76
	XVfCH4wUQAniOqNemlfEVAyAArl6SGmH1eiTnvBIsKOHMqSTLg==
X-Received: by 2002:a05:7300:104:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3875216a3cbmr7645650eec.27.1796562524331;
        Sun, 06 Dec 2026 05:08:44 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.80])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm33348308eec.25.2026.12.06.05.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:08:44 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: hda: Validate codec address before executing verb
Date: Sun,  6 Dec 2026 13:08:21 +0000
Message-ID: <20261206130821.2740-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <878q22sm0b.wl-tiwai@suse.de>
References: <878q22sm0b.wl-tiwai@suse.de>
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

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj
