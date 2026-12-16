Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437209;
	b=CGNRnb5JqhNrYwhmZVI4QJQerMWtMfoGrS7JsqG/R3AW3rxPlcsUAbbvyVcHZkVAByOn
	 2CUw7TkTp1DMVvP9LDT79XpyQqmgLMbcxv+cE8tPDFmo0Ac+dCuFRSIA1Ah03SOP949Wn
	 u9zdQNIwaynVr8jxyS1mM7HIeUVJO2W27S1SoWlfT8tC90JZ2jsYrnyDH/Pb1cB0w+VO7
	 n+RyOfdogNQ6oNTT44a5kLUX5kz0GdLWjVgvuwM22sYGl9kxYQS0j6eZju6niHBmYUiq3
	 FwIjSTBWjxGk2qXCv+imY4N9K7vKI23Wz5P010mz9KTamCAkSFpzj/5CHc+MN8U1sfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=bP5XP7FlHf5MKjAUB4LaXsJafio/lW3Ta1n7rrOnrvs=;
	b=krD6TaOsFTH6JPGMD4+YESrNo9harCzpmAD47IWH6zIlk+1oxYXu6SzSoLSPjFuvGZXs
	 wd+Iwn0m2yEAY5UNy9+yHgMKVMH6erlCGSg9vPn8NscwEETE1XA14s0CM16GmMu9SWpuL
	 sukjBVP+28Wc4Ii9jLqUAPIOJK6g1iyfc3q2B9nAqYNCyj71ws8UnmyINS0JNrVvTPaqc
	 gwQY8iAb3TV8ILOasSc0L3mpiNfcpIjl6UVSfvXGdmFVJBOwJgYw8mUiHWqJAUvvIMfEo
	 5cjSXowOaS7JS4zdsJEg4jM2tXwO95/fMeTZfpGxH0R7T6I5QyDeFOiTWcpIK6FM9Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUW9wsCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F79606A324;
	Wed, 16 Dec 2026 16:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eUW9wsCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 531FE1F00936;
	Wed, 16 Dec 2026 16:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797437208;
	bh=bP5XP7FlHf5MKjAUB4LaXsJafio/lW3Ta1n7rrOnrvs=;
	h=From:To:Cc:Subject:Date;
	b=eUW9wsCS3cGGUjXJ+Tg9JiBc2BTv/xgRI+tjoX7C9EQtHMDE4f0M4XUWySoPZHQ3Z
	 Z8V9EDB881pdD6lLn1TM6MJC2Bg3F7I3aGIqfsCoTwADtJHcnCYr39mdpuRxW1o5r/
	 md4RDs4+eB1yf3rJpkl3MLEX1wpiax8mMDgcnbCk3JnYx1J2Mzpy1EX0RRrkQidaCy
	 ONlnLfLy+V7xzE2dV2Z3YsJNEAQMAgdKvSyukZqI6s6Ls/GXKAW4KJ29/U6tJ2hUEn
	 ie2QNacy9JXqQFh7oArM6dRfzGijxfoejSAQHZBgBms1ceYrIoVI9Qu4CMMtf100+E
	 isYG5JlzpU5kQ==
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
To: RAGUENES Jean Noel <jean-noel.raguenes2@cs-soprasteria.com>,
	Herve Codina <herve.codina@bootlin.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v1 0/4] ASoC: audio-iio-aux: Support gain-ranges
Date: Wed, 16 Dec 2026 17:06:06 +0100
Message-ID: <cover.1797436020.git.chleroy@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=chleroy@kernel.org; h=from:subject:message-id; bh=DV0Zzys13JItVGFB6aGE9C5bQUOo+syPaICwD7MLML8=; b=owGbwMvMwCV2d0KB2p7V54MZT6slMWQrbfv8/N7+v76F/G5BK+L6rPh/Mb1zOJPyXK3xl2B0h LjBCV2TjlIWBjEuBlkxRZbj/7l3zej6kpo/dZc+zBxWJpAhDFycAjCRL42MDD0GbF9NJv9bvHOp VuSKWY6fuGU+PDK5G9g+u7lnr0/T7BuMDAdWvNWY7mxzXf6FWsp/uc2vtE7E/Xxw8bT+u/8Tbu3 sbOMFAA==
X-Developer-Key: i=chleroy@kernel.org; a=openpgp; fpr=10FFE6F8B390DE17ACC2632368A92FEB01B8DD78
Content-Transfer-Encoding: 8bit

This series adds support of gain-ranges to audio-iio-aux.

This work is based on similar work done on simple-amplifier, see
commit 04a1fe8e6582 ("ASoC: dt-bindings: Add support for the GPIOs
driven amplifier") and commit d25e00ecd5c5 ("ASoC: simple-amplifier:
gpio-audio-amp: Add support for gain-ranges")

Christophe Leroy (CS GROUP) (4):
  ASoC: simple-amplifier: Extract reusable gain range helpers
  ASoC: codecs: gain-ranges: Support signed I/O values
  ASoC: dt-bindings: audio-iio-aux: Add gain-ranges property
  ASoC: audio-iio-aux: Support gain-ranges

 .../bindings/sound/audio-iio-aux.yaml         |  35 +++
 MAINTAINERS                                   |   1 +
 sound/soc/codecs/audio-iio-aux.c              | 139 +++++++++-
 sound/soc/codecs/gain-ranges.h                | 225 ++++++++++++++++
 sound/soc/codecs/simple-amplifier.c           | 243 +-----------------
 5 files changed, 396 insertions(+), 247 deletions(-)
 create mode 100644 sound/soc/codecs/gain-ranges.h

-- 
2.54.0

