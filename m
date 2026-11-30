Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036374;
	b=p0GOBfU0nO2NrfCJT5/O1R81sOL8pjKNGNTLDhfYezdpV3LvPXCuo8zF5cBi5c1W1lKG
	 TvzXOCcYq22t/PYANVlU8pF8eZcPbme2FosQsJdQOx0Sf6i+CR2fbCp8quLfX+san/NgU
	 NM6MmNk0KOAC2jv8hwacoUcUe45gTELA9Ehsh139hO3ER8f3ziUf9NgUxQT3tu5V6DZ7D
	 aidJ7zPZYnEqrhB00eybcHAvBJYeDhEOrgLThu3mFLYB6LJHhtHvu1vREvB0qIyYFBy06
	 1+5BtlSCFjokN8XL/gF2s6OQzHv6ZiYcdLWf0wb9oUUsASeqFGKZMxMbihsu+GlGr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=9rFj53fsZqQafVwWUw8vM9C6majt0zKu6kMXc7AmXM4=;
	b=A397oDvNw+ybDozf9XjM3uNL1nqr/FEDG2oCaplVXxsnkWE4o2pbJU+VPxW2pfIIlW86
	 euXBLcb6jgQIXadPpvCYLH+eUcfuN0o9h55i120mlac/sFGleZgCMWNl5ktsi7XJuJVpo
	 F4s7GO7A36aCedZnfwr/N3TWUMmOwyl66HdqT/4ZQvKIjYvwqTU7iIVhW32Dbry+e5I1W
	 SzlngU2c33VPNzGDdoAZfRzt0w2s2YMH5pdTFtxkX9FzJ+Lyz5TT5goukdfffAW95PHs6
	 Hm9i3ASQYS44Chw0WFANWhtox3LhXrISdzTj+wve8AFRpqk+uU3Ea39DxKuRX3fkr9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNIgosLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8981F606A325
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MNIgosLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE921F00898;
	Mon, 30 Nov 2026 10:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036374;
	bh=9rFj53fsZqQafVwWUw8vM9C6majt0zKu6kMXc7AmXM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MNIgosLrBH8AFYOVuMu/ybFKWiSOGJXQhKDyj2B1LMkzDPL0eGdNIeSHEDT2hHtHD
	 7NvgzaODBxTnXrgKvzyh4jgvwfiLGUrRyLVBC3CevtgGzpRAFzeLGK0VEQ7IbScqCr
	 xgQsQJDgtg32IuBPqXgOynnQ6CEW9HSLaxrG1Y5nKV1yF7SgaDhWpDZQnLiMvMx4LR
	 U0SsJY8qf2j2JADguC5lUS8kmFmQ4rZjfz0zp8tZIRUaEY6Enrhw7TPh3qSZTAyZ/+
	 N8JMZMqZiPSXAgBg694sgtWwnnVjqV9AA48rLaitGCwfK7tRCQv8jiEnZJG08dES1U
	 YjfKpwlYDTEqA==
Message-ID: <sashiko-outbox-240904@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] ALSA: bebob: bound the stream format entries to
 the response length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maoyi Xie" <maoyixie.tju@gmail.com>
Cc: linux-sound@vger.kernel.org
In-Reply-To: <20261130104949.2216908-3-maoyixie.tju@gmail.com>
References: <20261130104949.2216908-1-maoyixie.tju@gmail.com>
 <20261130104949.2216908-3-maoyixie.tju@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:59:33 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ALSA: bebob: parse_stream_formation() reads buf[0..2] before
  checking len
--

commit 560d5849ef69c1f47cc89934fe0f676a913fc19b
Author: Maoyi Xie <maoyixie.tju@gmail.com>

ALSA: bebob: bound the stream format entries to the response length

This commit adds a length check in parse_stream_formation() to ensure the
stream format entries fit within the response buffer.

> diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/b=
ebob_stream.c
> index 5850357cb3dad..8eceafc70a447 100644
> --- a/sound/firewire/bebob/bebob_stream.c
> +++ b/sound/firewire/bebob/bebob_stream.c
> @@ -730,6 +730,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
>  	if (i =3D=3D ARRAY_SIZE(bridgeco_freq_table))
>  		return -ENOSYS;
> =20
> +	/* The entries should be within the response. */
> +	if (len < 5 || len < 5 + buf[4] * 2)
> +		return -EIO;

[Severity: Medium]
Should the len < 5 check come before buf[0], buf[1], and buf[2] are read
at the start of parse_stream_formation()?

avc_bridgeco_get_plug_strm_fmt() accepts FCP responses of 12 bytes or
more and shifts err - 11 bytes to the start of buf:

sound/firewire/bebob/bebob_command.c:avc_bridgeco_get_plug_strm_fmt() {
    ...
	else if (err < 12)
		err =3D -EIO;
    ...
	memmove(buf, buf + 11, err - 11);
	*len =3D err - 11;
    ...
}

When a short response leaves len < 5, parse_stream_formation() reads
buf[0..2] before checking len.  For len <=3D 2, buf[1] or buf[2] still
holds leftover bytes from the 12-byte request header (0xff and 0x2f),
which do not match 0x40 or bridgeco_freq_table[] and cause an early
-ENOSYS return instead of -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130104949.2216=
908-1-maoyixie.tju@gmail.com?part=3D2
