Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993043;
	b=SrVVuPppvY1I6rSTJG6oxvMVRsZNfsNwY0mo/s/+kNeU4N/MYsEimF3+M44t/DNj+2Cj
	 O+BAJyhhidM/D9R2Nqe9Mp+sQF3vftlI1Crn8+cj5hOX5zu5PG2U9t/lHa0Schdpr1i7J
	 rhxAN81cHxxpwFzWNASPtMh7bqGK0b+Vdd0Ka53JsOowjS+Ju9FSZEQUVT0WfZo3gbcoy
	 CXr5FIHgJIPkvAyz4p88D/vN6/f1gVO6zlNphk5zkNCLWRopPxxnIXB4KDo6DMNmfrHMX
	 0eNbqy2b/DFVOcRmWzCUAxOai3XFg4Nc1n5FidybsVElJBOKNDFOd+mnpk33DLYD3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993043;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=6gRym/GdBsyC/NVzP69gDM5tEi1NP+kQ7cg/PLijLYU=;
	b=vzCGQEAUolH15SyjJQ5spejHI9lbWtCV+JNVtwwK9/j/0ltJKNCnslu6pRKxXBG0NHe4
	 phBLutRKZoiGaEeYN0kKMEcVE2usMcTRBP093GgvNdkaqociXHiq+4OVCQbFR1RAJGjAb
	 3ovPrphNrtNJuAmX6Dn7crDbPC31RpzJNrQDmLAaaU5Mpxnf/HV5hhzJkVuP6RSYrrfwP
	 m0TP3NRl8wIZPsmfJ/zJ5Myz9z2FHe5IBuzadWwsGK5f5dU/WXJy53LyehbouHuN97w15
	 XmS+ItAAXwShKsuzSCcp9mcvw8p4AQe6C70LwkWEJqfL0WyYlYJ4GQGI68172LUGDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrPfiAT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87417606A325;
	Fri, 11 Dec 2026 12:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrPfiAT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1573A1F0092B;
	Fri, 11 Dec 2026 12:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993043;
	bh=6gRym/GdBsyC/NVzP69gDM5tEi1NP+kQ7cg/PLijLYU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KrPfiAT2K3Yi6Y1y80U+I5VWSxIvLcscsswun6wFksP0+voUP1ErJeVaqzXeL2C78
	 ZY+Oq5ijewd3+7mXtWqaVjdElaOVvBMfJzev7pPc+0bV37H7yWJE14UK+FRM+EE8vw
	 mTpE8ZlwyV3Fyr3rkA0sTJzfM5jzLqcOka/F5CFO+pjPVGHv0uJScSBmydz/2MiDQr
	 fB5YDm44NawWKN425ZIUtvfYv9bEtuSUtf0QR2EqL1/VUVF70vWOVZ03AkoqARKGyP
	 qP8RS+EBgX1R5mv5tL0cxd+lqdt7YpHu9Dw47sMcEpDTqNhLygZVUKFoqfsAFgncQ7
	 uj9fx0AowE3AA==
Date: Fri, 11 Dec 2026 12:43:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: "Holalu Yogendra, Niranjan" <niranjan.hy@ti.com>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"perex@perex.cz" <perex@perex.cz>,
	"tiwai@suse.com" <tiwai@suse.com>,
	"cezary.rojewski@intel.com" <cezary.rojewski@intel.com>,
	"peter.ujfalusi@linux.intel.com" <peter.ujfalusi@linux.intel.com>,
	"yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
	"kai.vehmanen@linux.intel.com" <kai.vehmanen@linux.intel.com>,
	"pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
	"Xu, Baojun" <baojun.xu@ti.com>,
	"Ding, Shenghao" <shenghao-ding@ti.com>,
	"Kasargod, Sandeep" <sandeepk@ti.com>,
	"Hampiholi, Vallabha" <v-hampiholi@ti.com>
Subject: Re: [PATCH v1] ASoC: sdw_utils: limit tac5xx2 speaker volume to 0
 dBFS
Message-ID: <929d3170-d2f6-4b49-b93e-261feb9f7fcc@sirena.org.uk>
References: <20261210073311.3628-1-niranjan.hy@ti.com>
 <179692943508.176092.3930249947870449306.b4-review@b4>
 <CH0PR10MB49079A3FE18C86049B9682B888532@CH0PR10MB4907.namprd10.prod.outlook.com>
 <axvfKpRsZXOr3zLQ@opensource.cirrus.com>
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
	protocol="application/pgp-signature"; boundary="6L737WsiN8n7KYhj"
Content-Disposition: inline
In-Reply-To: <axvfKpRsZXOr3zLQ@opensource.cirrus.com>
X-Cookie: Never trust an operating system.


--6L737WsiN8n7KYhj
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:31:54AM +0000, Charles Keepax wrote:
> On Fri, Dec 11, 2026 at 08:54:53AM +0000, Holalu Yogendra, Niranjan wrote:
> > > From: Mark Brown <broonie@kernel.org>

> > > Sashiko suggests you need a change in q78_write() to actually enforce
> > > this, that looks valid to me.

> > Based on my testing with amixer and ucm2 on Ubuntu it did not=20
> > seem to hit this corner case. This is good enough for me at this=20
> > moment with a fresh system. I can check it in my free time and
> > send a follow-up patch. Thanks

> I believe since the SDCA controls use snd_soc_info_volsw() the
> info reported by the control will report the limited range which
> means a well behaving user-space will respect that and not attempt
> to write out of range values. However, if user-space was naughty
> and wrote a value from the limited section of the range the kernel
> would apply it.

No, there's an optional config option that enforces the limits but as
standard they are purely advisory.

--6L737WsiN8n7KYhj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsb8AQACgkQJNaLcl1U
h9CuBAf/Vlk4z8ehJ/eG9Aov/rP6oBECOmMtR5WKemH5C40CSGJPsBcECQ5yoGEh
NbG72utH66+dCjkURLeJUY7bRRzuwNdKcVEYoMft5Fz5Tq72SlrI3ljralkppcDM
wjuVswW46OVGEEUEnEkbP7ftm2J0sG81qSemnUHGFSRtVfRJMPRFLMj2UwOOh3HJ
tOyrRNyRVeiZnnc/Uwt+tjT3vG9oYIfkG9G2tT5qZIrs0MTS/3a09+wojTB/HhZc
fmzbU5hCYD5wYyC9feDEIQfPa/UDJusF2+Sl62xKWDKU9b1ihibVHWrjvYmzQUnL
tQcFoRNWwIMu9/FuLVa9EA6vjplRhA==
=pQjG
-----END PGP SIGNATURE-----

--6L737WsiN8n7KYhj--
