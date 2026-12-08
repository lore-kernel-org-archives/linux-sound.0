Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705362;
	b=UOmTakThToH9nTMkAUiLCMEpUkj3koBdkvOhtXb0MiWaPjv0hzR92ZjBVVGuCssBb3vs
	 Sba9/lb8bWUv+KLElLmL8H8uaxoZRRYY5+u5CuR/pakG193+fXprwJ6OhvLKYPMYsQTs7
	 xSCBW75yk0pQC8nc8KpBAd3TtrBezMlyQMZVjBpgmIZA5uGn6RRVFocZwwA1A+vC69+Mk
	 hGdpr1uPI6wxl/Jd4NOMF4V/7EIYCSdvu8uJDiyejpd/FRWHTc35mXyGvvlLbaDV03Mbv
	 lfor5j4uPJl7U+Nv0Qjjt+FEzJjNupVzoS33xKd+gDDTC61U+5MZqks64ITBlsnP27w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705362;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:From:To:
	 Cc:Subject:X-Priority:X-Mailer:In-Reply-To:References:X-NTES-SC:
	 Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	 X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:X-Coremail-Antispam;
	bh=1WnC9stDcQ6imcyslcrzcAR3vV6I+WgGaxmJJfOdrWM=;
	b=X/7k8nYwAodcR8V4CiUuzWpuGadi43KMbJBHQGGhhKsLZhe+1blmKCo4iHrAR2LfyfXK
	 0gq9OElmkbh3xfOTrSrRhNsRYo9VJo1tbHTo/JYm0W7CCvr2qmqJf6dHLiBkQ4UC+LiSY
	 GfIV8acMSuKh/t5bsNVbWF+HzuLYlSqsmL11l6BND6Xebwqhwe7zdj2uP5JpsmWYoTufh
	 sLzA3RriFUkwRLBXg9ri317pLGN8bmN0H/VcymLFK8IP8Ky2KZlIrXX8VIXALa/Jnb1ie
	 HTeAkSly8HgTcP8QEvOUSxaXZc9qd6KE7DdXdjPYT9kO9lLu07ap5dldcR+BStohrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UIBmZ7DN;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E00C606A31D;
	Tue,  8 Dec 2026 04:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E00C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UIBmZ7DN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=1WnC9stDcQ6imcyslcrzcAR3vV6I+WgGaxmJJfOdrWM=; b=U
	IBmZ7DNubP+6aHxUuebXbKws1B6LCYKCNtlpIj0zl6Yi6j8xk2pWMrz3RSorJTL0
	LfOl2hxwq5aaUYW/uKtdPwk7FOvZYyuyHfns0iy7OBjs4QLNjatFt0vXlKIJ+VzF
	+b+TPTNV6xk4+STTYuLmtyiralzPQZ/tu1tMaAUI28=
Received: from fuwh1120$163.com ( [240e:604:311:b4ab:f6a1:7b0e:3b93:611d] )
 by ajax-webmail-wmsvr-40-115 (Coremail) ; Tue, 8 Dec 2026 12:48:42 +0800
 (CST)
Date: Tue, 8 Dec 2026 12:48:42 +0800 (CST)
From: fuwh1120  <fuwh1120@163.com>
To: "Mark Brown" <broonie@kernel.org>
Cc: tiwai@suse.com, kees+treewide@kernel.org, ajay.nandam@oss.qualcomm.com,
	srini@kernel.org, lgirdwood@gmail.com, perex@perex.cz,
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] ASoC: qdsp6: q6apm-dai: Close graph and free prtd on
 compr open error
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <e4fafd65-ecef-43e4-a2cb-0b8b1a3e3185@sirena.org.uk>
References: <20261207070849.4113663-1-fuwh1120@163.com>
 <e4fafd65-ecef-43e4-a2cb-0b8b1a3e3185@sirena.org.uk>
X-NTES-SC: AL_Qu2SBPubuksp5CCQZekfmUwSj+s8WsO0vf4i245fO5B+jDzpxx0fR25vBV3H7cGCFhGSuzaUXxNL1PZjYq1EcJMqgO+l1gtwy0+Kd8ukFQOghw==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=GBK
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <83b21a1.417f.1a253fb8468.Coremail.fuwh1120@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:cygvCgDX34wrjBdrTE9+AA--.4570W
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7QvNbWsXjCvSowAA3s
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

CkhpIE1hcmssCgpBdCAyMDI2LTEyLTA3IDIxOjMxOjQzLCAiTWFyayBCcm93biIgPGJyb29uaWVA
a2VybmVsLm9yZz4gd3JvdGU6Cj4KPlRoaXMgZG9lc24ndCBhcHBseSBhZ2FpbnN0IGN1cnJlbnQg
Y29kZSwgcGxlYXNlIGNoZWNrIGFuZCByZXNlbmQuCgpTb3JyeSBmb3IgdGhhdC4gSSBmb3VuZCB0
aGF0IEkgYmFzZWQgbXkgcGF0Y2ggb24gTGludXMncyBtYXN0ZXIuIEkgY2hlY2tlZAp0aGUgQVNv
QyB0cmVlIGFuZCBmb3VuZCB0aGF0IHRoaXMgaGFzIGJlZW4gYWxyZWFkeSBmaXhlZC4gU28gaSB0
aGluayBteQpwYXRjaCBjYW4gYmUgd2l0aGRyZXcuCgpCZXN0IFJlZ2FyZHMsCldhbmh1aQ==
