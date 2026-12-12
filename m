Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072503;
	b=PT6vdIETccbms5QawZp6sIaLxyGRIKZLSGZZsXCZLzeSq816but2nfrc/Gk11G027KDl
	 7xMHC6u4foS2I/h7XiO3X8yxXrqzTgk3UwmKSE7dQJNklWYVuzYIGwkNHz+sZHuGP7AGs
	 l2h6gn9Yxru09asqDKGFizyqh2n26RzAurItam1uWyiW29OIKaCJgDPibC/FF5nlne04+
	 KD2kIErs6tjaW1NfXq8qiXxsplZLY93qWgcMOLx57v7aRcD1/qZu0bgx+3OWRJ1PTmaWZ
	 TBCRiCTbWQF/SNWvTwlwOP8x+9BjQYufupL3UIO1M/XZsx4mWmF1zC6U5Jp2qfvjMUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072503;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=+Ek4axWQ6T9TqhTLazLvYXbuUp+uI62yrF/zZY1X9yg=;
	b=BsgPFPeDVN9GjW0gx99ZTdtaU1XxryP+HfMd541S7TEUQzxU5t0XKK2VsbS2ZPqbL7WC
	 TQVeMI6I3s7pdy78JYi0FD/g23hsxDgxkUK5H/bkG3w2+4Xy4CAmlosp1u04qQfiYWPBo
	 lu/cGKNT4SNmeUQy+OX1D2RqslUvQsC8eKkqty60GvZ3DnZtms0ebyqTTRy1fJTMOkKee
	 +0SFlg5GlwMuaJK1mi7NVyU4Y5Tj0ANsfdadjt7hMNAQLloV45wgsfJiVUSecYB/0cf0y
	 aMQvEUpRcpJ1fLaRhb3bJF/Yfldl+UwUZQSfxA+RDRJQAX40o8lq1tVmViGtMvwtiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5t4pwuU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECE3606A31A;
	Sat, 12 Dec 2026 10:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5t4pwuU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025A71F01562;
	Sat, 12 Dec 2026 10:48:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072503;
	bh=+Ek4axWQ6T9TqhTLazLvYXbuUp+uI62yrF/zZY1X9yg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G5t4pwuUzt9WMMQHm42AF8V2MeRjCJJqznCNyJ2RSWErTOEHwVhgowyR6qoEUNWfz
	 8BekhmVyAT5K8b0EzvjktlsBZ+s8r3/faNLcdh1LencrY3J3yajA9SZAekeB0HLcak
	 DNYRB8EsPrNhLXIUU164NM9t9nO/mVMiR7IhiiKIZW0tVComHCH+8084bB2JJDab6K
	 kGmGe5SZrunCkydbUbbj/NFBRmUt7pzf7fKMdXO1KOU00EKeyQJqlz5LsNdkBj+Aj9
	 MG1PpJxbupUPip3Qvvyx82rICgdPqmuc/JrZIDPEZWuv7HWqSNJh4WZ6pzswVTTWPy
	 nlBB9T5ui49OA==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 829CD375B9C3; Sat, 12 Dec 2026 10:48:20 +0000 (GMT)
Date: Sat, 12 Dec 2026 10:48:20 +0000
From: Mark Brown <broonie@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: wcd-mbhc-v2: cancel button work before freeing
 MBHC data
Message-ID: <6d9f3efa-a5e5-4df1-83c8-5dbecc7b9863@sirena.org.uk>
References: <20261212093157.2754847-1-haojiang@stu.pku.edu.cn>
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
	protocol="application/pgp-signature"; boundary="Ekg6HOSSaxU66IqM"
Content-Disposition: inline
In-Reply-To: <20261212093157.2754847-1-haojiang@stu.pku.edu.cn>
X-Cookie: snafu = Situation Normal All F%$*ed up


--Ekg6HOSSaxU66IqM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 05:31:57PM +0800, Hao Jiang wrote:
> wcd_mbhc_deinit() frees the MBHC data but does not cancel
> mbhc_btn_dwork.  The delayed work is queued by
> wcd_mbhc_btn_press_handler() with a 400 ms delay when a headset
> button is pressed.  If the codec is removed or its component is

This doesn't apply against current code, please check and resend.

--Ekg6HOSSaxU66IqM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCax0mdAAKCRAv73Ows9A4
iTMJAQCorrwX/rd+9tm2SFwxE4Il8eqeAJ/PMP6aSSfxcfOfYgD9FJa7Um5kVzcr
P6eav7T1N1g5HIOvPaRrUwN4P21gPQE=
=/o+9
-----END PGP SIGNATURE-----

--Ekg6HOSSaxU66IqM--
