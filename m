Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126648;
	b=35LeN44M9ta6lRO+PiHH9pxAdRQnNAKR+7vjdeuqNOgyPYQwp/I/Z6Y5TAjCos5d8uzO
	 Egw/tntG3JPqZMiln8Ha8axvp0gVLxSpOevYNRxNQ7kSiDmdz9Tu6qVLiE4X8h/Fa/hxC
	 RyVHgJ4HTjN80TP0+8EZdXQB+X5PS3QiVj7yx9dAiysCD0nl+Wh8qglyuod9lAr1Ppml1
	 T+96DluGwYtcFph1Z0/suZz7VnLep7QZxeYN3suCTasv/pXSo6CdHFbRWY3WRlzwS9TJs
	 4IH5OnRTkWP1X62hmwNbqbGLNzTV3VEHCkOtrsTeZBcN+PAdtKv0M6+KQAzVYUXoKlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126648;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=IuANi8FLfEz8yzprr7AYyhdvMdxpeByQoyjxPtPujW8=;
	b=D9fJQeNO9LdnyLAUUcciNLDpWBtAjF3t2p63pI4a+U/vrmf0SgqPxGEbfJRHokM2aK0F
	 KiiwOw3Vz/6SRRJkea/uqj3jJN+X2A1FXEcq8td+IltdsnCwIiohCROo0CMDGKIEagkwS
	 vLS+AbBR7in75EWzr1pnNO30tp07qsvbf1fVCWiPxUoWET7XnkfObm2a673aPC+lnRhfE
	 YN1dqhXureKVMq4X6aOWw+9Z6SWnNR9sAkWy9r/eUEzZwh1BNzJyNdT2/uC0/boBrQxLV
	 8LdRE2qhakhfSXTx7mWVo7lpmWs9r4SEoZvRdUizGSDIOlM7ef5usAE0Ym5QqNTdLLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR8u7YGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF73D606A334;
	Tue,  1 Dec 2026 12:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lR8u7YGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F39B1F008A0;
	Tue,  1 Dec 2026 12:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126648;
	bh=IuANi8FLfEz8yzprr7AYyhdvMdxpeByQoyjxPtPujW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lR8u7YGM6BJIf/9lS8Tqx54/mOX1Ag22xBIKWE2VatEbUcCZCMc+WLMfV1fBACTGf
	 L08f4dXUBHH1gTQrpybYmrA6B7Zy/ehJ9Gbsmee5rBDGqWMZNqu7iZClUtjwXC9SAn
	 NRd9qL/DlujvgOKu/CBkFq3Z0CUA2Bj5vKLe4ZFLyS4X7Bn8e0cUbezg1jD7MAhaFN
	 6GeLAskSnOLTaoFT24eG5+9xgKpMCSi3son/n1x0AmD/Q3aRx4353MFslbWfKKthXv
	 V9Et4VmfLbOGD74SmL8WldMciJs/PXXc7hszG2SY8kEX3AcVmfnQXEkwKRbOUaSZ3C
	 DKhhh3VBlJr4A==
Date: Tue, 1 Dec 2026 12:04:02 +0000
From: Mark Brown <broonie@kernel.org>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
	Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/24] ASoC: qcom: AudioReach Active speaker
 protection for WSA88xx
Message-ID: <7e0e812e-6e57-4fcd-afbf-a3938407a8f3@sirena.org.uk>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="uFboa8meHBaBrWoj"
Content-Disposition: inline
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
X-Cookie: Teutonic:


--uFboa8meHBaBrWoj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 09:22:34PM +0000, Srinivas Kandagatla wrote:
> This series adds DSP Active speaker protection (SP) for WSA88xx speakers on
> Qualcomm AudioReach platforms. It was tested on the Lenovo ThinkPad T14s
> Gen 6 (2x WSA8845), T14s Gen 7 (2x WSA8845) and the Glymur CRD (4x WSA8845).

This doesn't apply against current code, please check and resend.

--uFboa8meHBaBrWoj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsOt7IACgkQJNaLcl1U
h9Dy6gf/a4C7hn2xGdRBFjE3gOAhYKsRefKtp4UzHzD3j/P2b3Zwik6AKZAJInRk
9E1ur0DjVv8JsINcZ59x7DOHGmygvxSGRqaijgfoQ5K+/ppZaBRx0cBQux3Xw+4O
CQGBoMEKnA6W5ZRhvDvYKnmxbp6PqcOoRWYgeVN6PYjWOJZ1O/GR4szrMMhKUae2
JXJeqzOAthFTPYrpFomD4V3+IcWWEpFSILbYsiT1T+EGkle0LsUBP2cua61RnKGX
8bmYASXM6tESPPiDe0nqqQ3PsfVC0QYGDdZhyaHZGQGXWwQgWwXIfdpfBlE//MyN
swrFCfN5FpiLHkWfqCr9tPoFJ05+YA==
=QcVg
-----END PGP SIGNATURE-----

--uFboa8meHBaBrWoj--
