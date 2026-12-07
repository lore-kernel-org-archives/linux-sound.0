Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656043;
	b=m+hAo704JZntIS4D4evL+TuHy7CxDUWqg7Ey6buaEUGrHZJXoW6W6S6hAUfNpqS/ur6Q
	 cfLrvWOIzjLHDvlPk3oF68D0bC3yd02xBblEMube97ny3wkTtnJpfhpY6hODO1eijHsRV
	 ph71aXRLn506ZnXf3p3J9byggP43ebeS97JY9dmscq9GOQZXNUSWw4D2Is2qxwKSWN5NL
	 W6aK1KpCxmmf+qL/PrcSJzewj/43KOg1l2PpDzKGdHht98yXPF1bj4l/cgSLOuihGGMDn
	 jD2Yh39We7X+f9wyTzZCH+hLe5iRJYQwZ1N0NKom9p9H6+ucNgf0ZgAXGU71vW1Jc6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=8ogObKNRKNVArU2OnmScSi5ZJ08pAK9sYVXh0E08dj4=;
	b=yAxRnbui7hxp/lnNdNWqP3/Hik4VO+yZ085nt0ZQahmJqH8kLHfSmbQSccCHE8DWG8FB
	 LK4Z7rxBonVBxdoBRZQNCK6WArnWYtML4RezlG7qsEinDa2jb/W5wu3lLWWkhb9wCz8PR
	 Xlj+rYQYeyzxI+FDWISJQE04U8AnW6l2kq596/zH/4QFwtWiMUVt812qAms6IWfYdwDU+
	 aSfd9xzXYUVFsy+h/C4aZg8dWUmyoXwZu51v+67R5JLnbQj9ZkpM0U5xQ7Ldt1hPHYEFY
	 cB6FbNi8seao2bN4pjxKkE9423ARUuiEJ4Y8kmJAaILXIzoGlxzkh8E3rWRXQaZeORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYSCRiI7;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B627B60A2601
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B627B60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYSCRiI7
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so1592080a91.1
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 07:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656041; x=1797260841; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8ogObKNRKNVArU2OnmScSi5ZJ08pAK9sYVXh0E08dj4=;
        b=dYSCRiI7qI/RcB068+qvz5x4X4mpiLO6k2Ex89UHw1qUgxm4IHtnTn8hIGcmTpF+g0
         aMJVz6erKmA27ty1ZyNMBm3F+9DMB2fh4Mq/NSkGwp8qEfosDmeN81eIMvquZeG5e/r7
         yTE73fD4jJERF8tw1yMi8fxz//E6gKgqgUth4MZDt07oW1PEblRik7ihBtjZr4Huqod1
         v7NpI527I9ejp+wuANsT2selX1bkACS76qcQO0G3QkdKHNI30cr2Q0O57LMAYs2V2iDa
         4XTZIx+llHE67ECFYqJfGytds4XuM0Ma/CUD7go3rsl8vB/OyPXUIBsjK0ko7SI+yXay
         b9/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656041; x=1797260841;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ogObKNRKNVArU2OnmScSi5ZJ08pAK9sYVXh0E08dj4=;
        b=x9X8BsEdh2y2rO9lp2216TH0lzSnSgYjs50PpCXawg3gsRiIIZObSlJpfNjqVfTI7b
         MH0B8PkJl+j89aCQcWUtdcS02+Zkahtz5+zmIViKdtI7GIBzE7vbSq4KmNFzA8CLoH+0
         ATySiqqpdivK2sUNRrlSb0ctMIDETpNFHSWtoQfGJM7SkOVPAfSJJgLgOPllAQxufDFO
         rEmXlI4z9ABBIxmXwcOpxAOqzJNEhyd6P1Zcyv0geTi20adBw2sczx9ajVgrZrMAhkc/
         l1FPhPJdxMmj4YHcPmsTayiw1A1r3izvUchnyp6Gsx9oDptzMISyDCXKT9IdKt/MDvDh
         vhxA==
X-Forwarded-Encrypted: i=1; AL+hErFnp92EZbd0LqOUCYZoNyAdvA8r5bmupa35c6f7TrE4zIOJwP0+sj7eNa3goC+xK6SsZxfoybc1spz/kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmOUZzozc8PAuz61bowK/fAtB2sc1az2411XoqjmacLZQ60Scx
	pwP41hJHpQoqiy1ECGHVWNZYFiRK2iZBooBygqKaQwHzfRkmQQEPWYo=
X-Gm-Gg: AZFdTZdCzOL/IyY/a8+6jfHXa4XNldgX26pI6B9vGTqg2IpMQFXNi6QYJwJ0ng4Elak
	PIrg+UvjbUDCaRnWbK2a0DIluaDXfaXSJyWNWNLr0dRS9SB47kCSkhfVPy7so7I6xOKWHvYTA5s
	WiEYImERS3/wQNGV7A68UaA0jddH1A/78DOq0R35yQxmzMufxYsDI7517wCR0W9VF/EB9RzpaHF
	Ww4H8+Beqe2893JBfbCsBIW5Cogs4Tv902jrL/WeXiscfoNzN1eRk6Rnr4tEkeHC0M3bETUudu7
	t1c6w/p/n8iO8sanqI/CnQeGI4BRDbjlGuv3FMVyo18cFJL4COWAHWamPHChfR12QhjGbOS4yzV
	+xdZ8eU2U7arlG276iqdMEARTSiwZMIbDfZ+tqdG2ath9uaZE5A9ALwfXDf4XHKgmQo8Ii3NBws
	8JpFcNZ6yoSG+L3b+jcBGcOHDQescMU+Fk6R2pgNMShR93YmZFQ51u31uPcFMkMF8dYVlUOuOqe
	HlUS8SwwmvxAP9pLsC1Rj/DmUsD3b9BJ5sg5GtflDVBzGY2S6LBWahSUBB3NSNRKN8b9uQesxwP
	rHUWWwrg+KpFdP3vrjXeqGj4fP6U7dMfGXcXc7xSIN/9w+8h5w==
X-Received: by 2002:a17:90b:2d0b:b0:3a8:c0cd:57f3 with SMTP id 98e67ed59e1d1-3b5e0624366mr9207405a91.18.1796656040787;
        Mon, 07 Dec 2026 07:07:20 -0800 (PST)
Received: from smtpclient.apple ([218.212.26.103])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm23606395a91.15.2026.12.07.07.07.18
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:07:20 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] Revert "ASoC: cpcap: use the platform OF node setter"
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <00293d5d-3cfd-47c2-a091-1f9fb21807ac@sirena.org.uk>
Date: Mon, 7 Dec 2026 23:07:06 +0800
Cc: Liam Girdwood <lgirdwood@gmail.com>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <172AC482-8F03-4162-8D50-6F6291BDEC71@gmail.com>
References: <20261204-cpcap-revert-7c77abb58d64-yigejiang86@gmail.com>
 <00293d5d-3cfd-47c2-a091-1f9fb21807ac@sirena.org.uk>
To: Mark Brown <broonie@kernel.org>
X-Mailer: Apple Mail (2.3864.600.51.1.1)

Thanks, and I will do avoid these mistakes next time.=20

> On Dec 7, 2026, at 8:30=E2=80=AFPM, Mark Brown <broonie@kernel.org> =
wrote:
>=20
> On Mon, Dec 07, 2026 at 04:46:24PM +0800, Yige Jiang wrote:
>> This reverts commit df67373b0eec5a614b4139974e53f6b61181b47d.
>=20
> Please submit patches using subject lines reflecting the style for the
> subsystem, this makes it easier for people to identify relevant =
patches.
> Look at what existing commits in the area you're changing are doing =
and
> make sure your subject lines visually resemble what they're doing.
> There's no need to resubmit to fix this alone.
>=20
> Please include human readable descriptions of things like commits and
> issues being discussed in e-mail in your mails, this makes them much
> easier for humans to read especially when they have no internet =
access.
> I do frequently catch up on my mail on flights or while otherwise
> travelling so this is even more pressing for me than just being about
> making things a bit easier to read.

