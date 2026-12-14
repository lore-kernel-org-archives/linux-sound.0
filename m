Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257007;
	b=M42joDRgD8+jcEYi6a5a4VazRj3GQX/m/2vgZzLJZkSr4toh2/fEIofI7r728sJgyAfx
	 X+G1270JBpaZlvT+9Hyk7hCZpPGQ9U2uxwLu7bP8qGBJB08kJGMLSNr5oHXOzBczdMV1t
	 rK8BCuMnDTfy/hBx9q6ngAmfwTCkpKxFW3IGnQIlIIJ++1YfhSDLGdTNK0/ZAVv+ldAEV
	 UKaEVb5qrx4Eikg+ENc2cHPkFRri8mHdhlWqslX4+UQOTO4gFQoWKyztpxZ6bpoA5AAyH
	 sg59DKtHPSHUzr7c7Mwg7Mi3e5Qkm5GmakacBW5krHfSMXDy4PkQgkQFPT2iSSe/S2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=L18yoCfxMWHLZH/3+MvhRswih4U3Oxfp9+WsNv7xLk4=;
	b=QZ4CEzx0jFiEhNXU/hhsfN9BFYhWdt7KGiyiMycwUr64WrB77dc+nbb+4vTmkRlyVeIX
	 XXB+3bf2pGBBUNlvLGsazMPejEKckjRZJBpLToYJ5166aQl3itL+g2I9kFYU/1bGZOzom
	 xFQJtW8SlbRd1Thub+iMs3tOAVl0P9CxUMokHPpQsjfBe7wGRbFW7lIdBXeNP/NoMWEJY
	 iGe/IUdXAMe7hY8jLCbM9KzDpfkV6feq+d3IjuVvlMjyO/fkFTGpmbjcvkce9+x99zVcW
	 PnwG0xej73AcFNWV/j7qVwj9yL4KHLygiZUTua3goswNdp0fc6YVj+B6rpOnHNUmBcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhJoiwIn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA746606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 14:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhJoiwIn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C5A1F00936;
	Mon, 14 Dec 2026 14:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257006;
	bh=L18yoCfxMWHLZH/3+MvhRswih4U3Oxfp9+WsNv7xLk4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hhJoiwInoyEw16TpYYQl+TLf6bE2F6f0faXRRgJW81V4HvtLCZrIO7UuQEZqFJ2J6
	 /aG4wfoQquBXCnXFiJE+LPFsfY90lKFuJ7a/c/ic2viG0J+lG3DsA9zeTopRQm2ENv
	 lLpPu0yqZ6Kx+s0VqIcKCd66L/qUf9tUHQgLFO6pc0WSkq2nVzhbscJqDD0vhzrwWH
	 uUf4il08bYUmnGSigKMEg/vHvuJeHzJrYvaqcjsEIlyIdEbOluX+Td3MMS59xXkvWo
	 aYEfUtCYSyetMADTYc0HxymefzkIpwLVGGfvMOEmYhqoucRWPSscy/Jf48o1iT3aU7
	 vNDFpMPjT6Edw==
Message-ID: <sashiko-outbox-268663@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 RESEND 4/5] soundwire: Include the current stream
 when preparing again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bard Liao" <yung-chuan.liao@linux.intel.com>, linux-sound@vger.kernel.org
In-Reply-To: <20261214134944.166619-5-yung-chuan.liao@linux.intel.com>
References: <20261214134944.166619-1-yung-chuan.liao@linux.intel.com>
 <20261214134944.166619-5-yung-chuan.liao@linux.intel.com>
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
Date: Mon, 14 Dec 2026 14:03:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] soundwire: missing Fixes trailers for stream-state filter bug
  fix
--

commit d78fe9a8d62dfae1231259a4ea253e4ba5328bfc
Author: Bard Liao <yung-chuan.liao@linux.intel.com>

> soundwire: Include the current stream when preparing again
>
> sdw_prepare_stream() accepts a stream in the DEPREPARED state without
> changing its state before parameter computation. However, the generic
> allocator excludes DEPREPARED streams from rate groups and port
> computation, and only includes a CONFIGURED current stream in group
> payload calculations.
>
> Consequently, preparing an existing stream again can reserve bandwidth
> without computing the corresponding transport parameters. The filters
> need to distinguish preparing that stream again from depreparing it.
>
> Pass the prepare context through the group and port helpers. Include
> the current stream during prepare even when it is still DEPREPARED,
> while preserving the filtering of all other runtimes and the behavior
> during deprepare. This supports preparing again without temporarily
> changing stream state.
>
> Signed-off-by: Bard Liao <yung-chuan.liao@linux.intel.com>
> Reviewed-by: P=C3=A9ter Ujfalusi <peter.ujfalusi@linux.intel.com>

[Severity: Low]
This looks like a bug fix for the stream-state filters in
sdw_get_group_count(), sdw_compute_group_params(), and
_sdw_compute_port_params() when preparing a deprepared stream again.
Should this include Fixes trailers for the commits that introduced those
filters?

  Fixes: fdd1faeeec14 ("soundwire: generic_bandwidth_allocation: skip DEPRE=
PARED streams")
  Fixes: 25befdf32aa4 ("soundwire: generic_bandwidth_allocation: count the =
bandwidth of active streams only")
  Fixes: 62ada17a6217 ("soundwire: only compute port params in specific str=
eam states")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214134944.1666=
19-1-yung-chuan.liao@linux.intel.com?part=3D4
