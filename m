Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006171;
	b=FNW7ObzxwpTGnTEo5KS/jkzzk6/hCF9ZXOa1/fM0JqNNGbaXjxwQ0Q9bYHIqdKxMmHHU
	 ak6YXDL4hjKxZwlY15m4bHfqtAqBC/KBKI9qQAVWMZQaGTF0s892KOqKdCL6cj3FNfHzp
	 za2G7DV3EA8XZwCE0rq918IM5fv9RkfZAuCNYSkXg9vpMjl6CGIMKU9xlBHy17+6p15mm
	 qHif1A0n5ind+E+TzNFQUWvs/iFCU4zk6iWeraqEVLHdigV56zEaoCjvIEFIQf6NtO+WZ
	 +dziWBDPhj9kZDyWWpBCt6MmQcQTxE9ag/H0Ff63RJBT1QECrG5Ro/hi4o8YezX0YvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006171;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=g799HFNoms64RiHxqm1jb9TqlrAoQpKLxYeq+Xl33pw=;
	b=Tyc+fZEtVbkASQflPUmgw8Qg0AiSSDMlQB2zSzqzKE72tmwdP2qpzcAo6TdcgZsiVHBA
	 Z/61f5DbNcYZJdLp2zJW9MbhsLwej/PhA/T9XhuUS5yJFDMLPheOU6L+o8vIYKgaEoTZ9
	 cNn8z+vETOSCgAxvtd0zw3IYzyWgaKDsxzbCIDnZ0pr6ezCa1qgEvk0bfGc5PdOR/doqT
	 BT8SgArC6+oHkz24iLRynOvFTeihuIlP/aA8qmOYnbkSz0tFWiibRIdo4XLF3CEobCVD4
	 9fcOgbEsdLXZFiDzjA8JklyB+gcjdJdOp5N2ao8X3y//kLIk5QLuzHnzK4ORBFYI+Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bsQ21yt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3B6606A327;
	Fri, 11 Dec 2026 16:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsQ21yt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C898D1F01563;
	Fri, 11 Dec 2026 16:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006171;
	bh=g799HFNoms64RiHxqm1jb9TqlrAoQpKLxYeq+Xl33pw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bsQ21yt/8FTGp3XVt3QQ8PR6BtudDp/bEPBOH5Au0i/ZauqTuWmSYAN9RtTb/5rJ2
	 Hun9bH/6POndyCVvfAIOeUZcLRxS7JteDkibB5Sofiozv5yQoKlIbEtoy66YbYBsjc
	 tmiGcZmwikOBbCNxfeCndYlGNHIllwG60zZUXUEksN+FsZgQ26o1F3+6/+W/w2xlj2
	 sPOJJ95oNFX9t8zveBy1dpYF6GaqZvuGv4n25o2DPMtf62v6ceSZJer9RQ5NH9436d
	 nq31LYFI0sCSe5MNlh8k+8URVTPXQd2Pj1s/mZszUhVt0YnZ8byOOS7eoxwyBWHypQ
	 /YQVyuCvj50HA==
Date: Fri, 11 Dec 2026 16:22:47 +0000
From: Mark Brown <broonie@kernel.org>
To: Ricardo Castro <ricardo.castro@zoysoftware.com>
Cc: linux-sound@vger.kernel.org,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: amd: yc: add HP Victus 15-fb3xxx quirk
Message-ID: <31f9bef3-9a95-4fee-93d1-141fe567583c@sirena.org.uk>
References: <20261211154533.208852-1-ricardo.castro@zoysoftware.com>
 <sashiko-outbox-263897@kernel.org>
 <179700556694.290339.5545098438552350735@zoysoftware.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="V/cGGIvW3Ywi/uzg"
Content-Disposition: inline
In-Reply-To: <179700556694.290339.5545098438552350735@zoysoftware.com>
X-Cookie: Never trust an operating system.


--V/cGGIvW3Ywi/uzg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 12:12:46PM -0400, Ricardo Castro wrote:

> Thanks for the review. The High findings are correct: snd-pci-ps and
> snd-pci-acp6x both match 1022:15e2 and accept rev 0x63, so the DMI table

Please include relevant context from your mails when replying so people
can follow the discussion.  Interleave your reply with the context.

--V/cGGIvW3Ywi/uzg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmscI1YACgkQJNaLcl1U
h9BAfAf+NgfRK9PyC+eP/8qmlG/TRMwWQbb4e58YKMZ2/HeCUrhmvIxyjG6VzSVG
enhiZyJLGe9mnydEIA7ODdLl/ULWycz66wl4P55wIIBuyWTAHyJyNSSjFzoaHL+W
Cnq2zg+Kff5NNAOf0IHpeEwh4JeeFIzgxHQK07Nkr+c5pDacc7CA8KqwiU9Sp3QH
zkCEIXqCcG2vyynywnftnGU57QCIR+Aw7dICAftVsaxMvs45MaECOS2PcPhMMGvQ
BaQ6AlOz9s1BYdSo7wnaBcgF0Z1v3CyZsK4MbAojMIEpSKnSxA8fREM1N9BxvFzX
L1dMs7bxorM5vEr9nvgT84wiyatzvQ==
=mlDD
-----END PGP SIGNATURE-----

--V/cGGIvW3Ywi/uzg--
