Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826245;
	b=DojQ1bAhyOE29vr8NWXUhNOGAPF0wQL0Y0dyYoDtginh8up+s198NEmOC2jOMMWM1cAw
	 R7+xnPgApRgPs0Jlikw8FdaXRr9281LUanMfuoaLci6lsnSHJs+dpcbdLf4Q11CbffIpq
	 yN+sC2XcoICcozk8VGrgbvpTPXWxGrhzeHTLWlBn5YF4YrOXXljbY5P0SKYlg/xkDmLbz
	 jPbv49x3KvHsazLCbmulr/9dwVBv+1Zu4m89jh+reJDzVuSGGPCivvKXC9NwRNBoH5S2e
	 1yX2cW+ZIHkymbAez/H/QvWEqKTeJtFyHgrBJtwG0aytg4ruBZqwIRYLRc6qiq3wUAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zd9CivhZxI1JEJcGVeAieOOCymYZrTLmONn4uqeHmfE=;
	b=q+n0vpXif4jKWUVlFDIT3RcS9OWFLc8Z2JIwS74UGMjo/Ty4qoAQxD+7kIZAyRkxYbDU
	 8UvnFzlaVmRxeU01MMAVI1EOIsoVdZgZy6ZZrkpoCFwghLNIEeHZln79lf7Zu8rxwWNRC
	 dP+N0Ji/s2ntw87a7UUgUcIHxla0kaCPQfzVLZctMY8dAUCWDU48PdCr8x8mk+iGDdqiR
	 BPO1ggFLXeHM+8Q11OjJjUzdzpj86mnmnFRk3AOGlOyJAPJRrYnefM2IIr7YTtKEaUddJ
	 Gl1rGtBYVWCbia+XYHjKgk23ucefWQSj1acXuT/dM46pFi7nTdSiprDME3jtMgAJPdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0kZ6JCa;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0026E606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 04:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0026E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0kZ6JCa
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9528b562a48so135651585a.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 20:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797826244; x=1798431044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zd9CivhZxI1JEJcGVeAieOOCymYZrTLmONn4uqeHmfE=;
        b=N0kZ6JCaFGa9vU097LPu/sZ3xXZRTl/rfsBgClg8XdXQM8kXWAVKRlrmbI3hs+aQF7
         gak/pg/F/5fzuMHWEYVkIas1AWAZZZaciaKYxES2RSDPQb4Ko9VYwIbRgUBd8hyb0wpP
         fL0r0A5tQkm1FLXcrDePWX2+8WgdWbOkQVesBZrKyRz02ukXg3Zpi86kQRgwzLQaF3xv
         PzE14o1ejTEZl89YqoXo/icFe6Yo33h0GFmW8kP0r4HP5JEyX34lnEhrzHINzkcjgb3Y
         mVzH/zqFML/ci5SOgkk1VfMUzuXltg07aC8W8LZerzpbRqR6iBdzeAZVW8LcAsv7qglU
         cOgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826244; x=1798431044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zd9CivhZxI1JEJcGVeAieOOCymYZrTLmONn4uqeHmfE=;
        b=vSmOwmeeajF3/ZG0aJwDyim6xSgsSO3F7xmUuuW7H6crh+dOSyD17JcrUNYriZWOKI
         1aYksA8deBiz3hy0gn8AslaBea/ABgv+pfygo7pbTt54UcasNvThiifjLJWacgaeQExT
         aJVGK/FKkcs6wFd/sR8DAFSaQsmlLzjOVokJj7cM4ORCBZT+78fGh0XrffanojwLVNjA
         t9ycg8tzdmQUhvwqdfdjdPysjRwjO0CuJux1jsTA8thAeAK+fO/PBRECs+V6qwxp5pL9
         J7XzTGEcLDCT9bcH3nSmxnO2shAMbP740YTPKWco1S14hdpHUMT9TVeNyvTElujziV0Z
         LY1A==
X-Forwarded-Encrypted: i=1; AL+hErFd1sX8VYM9cngaPXV3WSVzCHcvBXu6Kpxv7adExJbnx0AFmBtiTgYnOMbi5Fd1rpOMuDobSU7PmpbaDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEH5DN3suPdeY6pD8MsyR+clmLH5QW5Zkul18/avPy1uMDUYjew
	EIP+N+fH16Hs0pfzLhrrICXBSh9STsFD8UjGyA4j8+yUW3Keq/mNxo5d2PrZuYagXzQ=
X-Gm-Gg: AZFdTZeCxbtAt+cMVLWw2y3vfulemVyi+J7zjoJE+iyq4TMQlvFcmHJlwVfN4wY5FyK
	5UgwJR0xTBGdiGnYZV64qgVw2N+n8F6kkwLbP4Rd+oKwPC2Td0rL0UZxOqar48V+/RFzrGryyFR
	mNDqUSZKr0LkUSG4dlJtyHjqRK0fXuUgeJdpWXRvXyUFfU3HCynlFrjeDoTEYyYoAaIP0lKUvwC
	2I82bTJs0y0Q7mZnL87q2x/DekYKzlpw1DvzrcNeGsF+GUdGs/CUEmmpz+mDaK1SpjQyfRN+OyO
	7clrn6DUQ2quL+JMT7xoWvik8RMU56LqeDWeGoyakljSTy8z+GhjjLIj9Qr0MK9ygUMkpt63zob
	oMOc9uwCy/fVJroqM3Lau2CvyxrbJgjOPFRlYdLVzgwGSehnPH9iO00fSzXj3jqf84/W7Q4LOrl
	yN6DgPO3xPsgFLza5AEiORGdRpzkqzxWekTpwAHaogHDwXIkmBf3qErPLzpc9zP3VPjFG5vcCTB
	1f4210I/yFbvLy0oHCpZUhTSVsZzJAqkiuF3EaNSJ2L22JqMhqSPzoOTIqem1Egc7AJ7tOBZtr9
	7AyKNbEGf5l7p8Duf8LQFuFz2NWgEgS7/9H8pWoyeL8/2/1IKdaGoTqTNeOI5QKhQLc+fnIvvWv
	10LoprMV7XdDObUqciBiU2qhrs5yvY6aZiByU1Aymwd/DmNI1np4=
X-Received: by 2002:a05:620a:448c:b0:94c:993a:82d9 with SMTP id af79cd13be357-951da0ba345mr1160876385a.5.1797826243947;
        Sun, 20 Dec 2026 20:10:43 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm393161285a.31.2026.12.20.20.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:10:43 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add native DSD support for Creative Sound Blaster AE-X
Date: Mon, 21 Dec 2026 00:10:22 -0400
Message-ID: <20261221041022.685287-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210135337.567806-1-jdsangster24@gmail.com>
References: <20261210135337.567806-1-jdsangster24@gmail.com>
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

Hi Takashi,

Gentle ping on this v2, in case it got buried in the merge window.
No rush with the holidays. Happy to rebase it onto the current
for-next or change anything you'd like.

Thanks,
J Sangster
