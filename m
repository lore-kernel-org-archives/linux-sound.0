Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163829;
	b=SNQoqYLtmBoekr6sRJygSU26bw3SMEFVn/ZGPucEPpwQi6wuZbAddZsGvWXZQhRxK5NU
	 jePpd0xSAgkHQwgA6q3o6e8QTkdpW2FHcPkj92J20V4Jwfe7eRTdDzEvRptuHO6f6QYR4
	 5NKXs2JRpEKEhuGyAZejLxIAJsv2LfkqHRE1jma2C6AKMxUMq8RfaxnJGAwKskdLGBGqu
	 8K2GN2ZxPaPcMUoB/SAvz3HjNZskynsWAgG4uiZxwdJbwMJxllaObFEmcGyNRO966jhd2
	 MspOsh8/jr7RSwj1Vfefe8BkrkVq4SfaAg116ky/5uWr2gqb4NUNXimR/Yy5gD/IY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SUPLZiVhBPDtliw7ygEqHiNKEa1nDRzwoRedNMKFiAk=;
	b=KOp7hJUovlnEtcP8AOOnUw4Fwwa3uvl//Z3SyjVi5YizVmNo2IBn1DMC3uzyP7dFxkx+
	 Cp4gUJTkpucldR+X4Q6ZIMfCbkPl6b7kR+w/DrHjUdZnUh0lkErg0yI0RqT+CtIFb5ovd
	 w2k9MlhbJxMss7pbZ22jB1Om3EDEKs9dU9FJDH2FRFtRQY+KNS0cTSqMZgShaaqdTlXYt
	 /ynYKZhZM1/WJqIfyxF8v0vWGTOt4LbehacaXAAqD3OR9YOwKxGaHP3xW0/pmuJDYjO/Q
	 LDFeEIibEKaEmVwdCW2hg29R4BYz+qVj81l16SptljNz1Eoei2TXyhsLuTPDvnMWrqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5ZzN5sD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55287606A31A;
	Tue,  1 Dec 2026 22:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5ZzN5sD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153E51F000C1;
	Tue,  1 Dec 2026 22:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163829;
	bh=SUPLZiVhBPDtliw7ygEqHiNKEa1nDRzwoRedNMKFiAk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q5ZzN5sDEsgAhHoMSQHrZnjHwAp9SqgzXQtdBs9QIzNfUFsbukRqh6wfBEHWdG8Gw
	 POqeWx5iOzKbQnXWqsOETyPGjqcD2j/nddi8hLkcxsCJlsm6VCD+qDBM/8xzHGzamE
	 LG++42COewiIKjGNzUrti0MUkNJ5TlsAIbigQfhaFMfd9MhRltOBRnF+op4YNnBvVE
	 n8zlNFVLwqIt8u5CoxrSa0lNq4f0uFPVb2KtwzR/FzlLZnm9Ebw1C0X+3BI0PkyMl4
	 zkLtfeqx/Z4moomMsYHWTNVIQ381heJqFFFW82duIx155avJvOnOYXGTOg9Ld3Tlri
	 En8G6cPTsCbFg==
Message-ID: <sashiko-outbox-244340@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/4] usb: xhci: Allocate sideband ring segments with
 dma_alloc_coherent()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wesley Cheng" <wesley.cheng@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20261201-16k_offload_v1_b4-v7-2-ad9ddad2530d@oss.qualcomm.com>
References: <20261201-16k_offload_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v7-2-ad9ddad2530d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 22:23:48 +0000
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
- [Low] usb: xhci: stray file with less pager help output added at
  repository root
--

commit 9a34f446fc2647327e62dde017bd0e4d15c9bc7f
Author: Wesley Cheng <wesley.cheng@oss.qualcomm.com>

usb: xhci: Allocate sideband ring segments with dma_alloc_coherent()

This commit allocates xHCI sideband endpoint and event ring segments with
dma_alloc_coherent() instead of the shared segment DMA pool when PAGE_SIZE =
is
larger than TRB_SEGMENT_SIZE, so that each segment gets its own page.

> diff --git a/b-audio: qcom: Free QMI handle b/b-audio: qcom: Free QMI han=
dle
> new file mode 100644
> index 0000000000000..333a0b576c5ea
> --- /dev/null
> +++ b/b-audio: qcom: Free QMI handle=09
> @@ -0,0 +1,258 @@
> +
> +                   S SU UM MM MA AR RY Y O OF F L LE ES SS S C CO OM MM =
MA AN ND DS S

[Severity: Low]
Was this file containing less pager help output added at the root of the
repository by accident?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-16k_offloa=
d_v1_b4-v7-0-ad9ddad2530d@oss.qualcomm.com?part=3D2
