Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943417;
	b=Y+EuhYepA+zbMAtlxmhgMsgjMl1QlvpThcz7S296O4bdgjE8cPkkIa+6Swf3IRWcpKQD
	 v+/EP0mVly/kwaOs7eD6j0ZEw1lHl+iidoVNLivugL4MXH4Ab3RIQtKKZps9/h7+MU7nC
	 j6yDIFQhviE+/vr9kwqelzWKqQcDI4W6gD4mj5d4+7jGykQ6qudkID6Zd08P8lQEq7XQw
	 qgjd4iD3Y/oWL5ss2ZoPOnL/3GeL7srUXjR2/eLv4PW3grenvS7P2icoX6cP8z4uq7jVi
	 HlunaAmFB3rprzaWvewIukzQTl5nNtcxToorPrJ75sM5mgJMX7tSkoUJUW9FiFMd6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943417;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6h3m+8p8+0jf5TxhAInv3VTgSc/54HI+gJQJFm2SflI=;
	b=OhzM0sAhxm24XzDqZR8uVxObU7uVg7hAnb/b0hY4d+yqR113baHozAh+WRYXAKAYxqPK
	 D2wTZ+iti/s/5nfnX06IYoIpNse7VYJsBSm7e2t9vG/ZIjS/QWkwMH8/DpFWuE70gd8bF
	 CQX5jWBQehDoMjTzw0bTIAzn9Q/+Wr68dA+yGOTClkk5xwGCDlAgYfsRnOVvvmhC26FD8
	 SnBeJ3P1Y2zvIUmNROCybPW2Igo0OCOQ8SWXdceJW4WTH/q3r2QH3UnbBYqG2Fv61slx7
	 1su6ZucQSIbjHG4tkWkTb/1LDbpfW4oFFAu6+tpHVn5hEc9NBLnp00nCyhdrekzJC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cu73m9Yv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB4F606A31A;
	Tue, 22 Dec 2026 12:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cu73m9Yv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 322E21F000D9;
	Tue, 22 Dec 2026 12:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943417;
	bh=6h3m+8p8+0jf5TxhAInv3VTgSc/54HI+gJQJFm2SflI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cu73m9YvM3rU4OINlxphzUN6/7U9GesEc6mNyc+NMqsV4ej/TNUJvrl8McJbtRwMs
	 kk/NX8trfmk87x4ji2TZniPGz7l07CbY4c2CTtJl060+o/M2JSzUDaVF2wXrLCmydh
	 uzaxbsnWoLb8TQFkWcPRl/edkzybtTQwf348T0RFsYA7GKwBCXtCetT91wLKmM9JVt
	 wF6/lBJzAuIdE5y4wURk92ZOSyFVXwJdJiZJJzN6akUUyWP5dAUSHa6rJRuY8aRG0K
	 YKjYOb5oDGSuBgVqAYJio4+exM1NbmIgxDqtwtuMax1IXIKeGCdY6yEOlshGXB1hU1
	 HpRLZ9oYjOlFA==
Message-ID: <sashiko-outbox-284290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 08/11] ASoC: codecs: aw88461: simplify the profile
 loader
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222123213.1311302-9-xiaqinghuan@mail.ustc.edu.cn>
References: <20261222123213.1311302-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261222123213.1311302-9-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:43:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ASoC: aw88461: commit message misstates prior non-zero 0xff
  sentinel handling
--

commit 46897e9577030ab0e1993c5546341ab97a94f0e4
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

ASoC: codecs: aw88461: simplify the profile loader

This commit simplifies aw88461_load_profile() by using a scoped firmware
reference, allocating the image with devm_kzalloc_flex(), referencing the
register section directly instead of duplicating it, and dropping the
register-address whitelist.

> The register-address whitelist had no source other than one ACF image, and
> regmap already rejects writes past max_register, so drop it.  The section
> still must encode unused registers as 0xff with a zero value; a non-zero
> sentinel is no longer dropped silently but fails the register write.

[Severity: Low]
Is this accurate about how a non-zero 0xff sentinel was handled before?

Previously, aw88461_load_profile() validated every entry before calling
aw88461_apply_seq(), skipping only address =3D=3D 0xff && !value and reject=
ing
any other 0xff entry with -EINVAL.  A non-zero sentinel therefore never
reached aw88461_apply_seq() and was not dropped silently.

Tightening the check in aw88461_apply_seq() preserves rejection after
removing the whitelist loop, changing the error from upfront -EINVAL to
mid-sequence -EIO from regmap_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123213.1311=
302-1-xiaqinghuan@mail.ustc.edu.cn?part=3D8
