Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830841;
	b=d/Ua5DGptHIOx7n7z0bnsrbP5rm6iPzojyDdUtRbNqBiqy3FpvA4UjbkKTmb0JzoVfaJ
	 g+klet4wmkfpSqMgVd9Gk7QpwQxeTvgkKQgXuWP+X3w/4CW2Xjijq60sCpx0buSats2V9
	 DfsGM10M/RUgiOOewxZ0rG7sRerN9xaV9KJ90/tX2D7DEAEkteMGfH7YyMIL0UVJHMK6f
	 vw8CQQxySalQtFIeTPQKAXry9lYEHUN9GGQySd46i+pVHvxI8nkfOX5s+jRNp7JrXaakQ
	 0c2ThKy9g1ihnMkn2SAoOmxXdqUMPm9xln0ex41M7cuxLOSd7K5iBGY45ft6FsYJI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830841;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tlVgvPSpNSXW7EnK4KT9+/IsPNb8xAK8JBYPPNvr9WU=;
	b=eBsRf+JARRLZEbz30BgZERcXEMLufY3AZXwWUCXBZcxgDsPZfmH9micSUuwg84CmmD0I
	 KguTSeiL15yk6SELnKGqPT83ByrizTyDHxkgeJFAIJ5u0HhZlI2X2l9m3WM82vdhaMGzl
	 Z332vz3792hy3pPCyOV6JDk3k3BboAQam3wVGMX0NsAuYN0/5XdjMTsQHKxXA5ctZK2ay
	 ZG76Bqd5B6GlM64kqgDd8feI6vSqjE491AKcHxPXButzwftTco7ofwoETxiVup7cUjuk3
	 sO0hG1yBiOp9JAkoNkqXXwTqzde1HuOzzKgWYv6KNpFbQICT2B4vIHjAm9Be+wI3TSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyPCcHMF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794B8606A31D;
	Wed,  9 Dec 2026 15:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyPCcHMF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865491F0092B;
	Wed,  9 Dec 2026 15:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830841;
	bh=tlVgvPSpNSXW7EnK4KT9+/IsPNb8xAK8JBYPPNvr9WU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JyPCcHMFwNzz/ix78hiR4CZEFklX5UIFKbm6/zwNgfxMB0+5nNhCELK4rP1roO0Ri
	 /AI4+kllJjpos/yO1XuFeZxzGzua7Jtk4c5qoGqnsuE3ac6QyfNvGBB0Cc0mkSotAB
	 2NytWbiayoOGdqdUgslSsW01RzDsUILn4qKrcWlwjPdAbnnogSLz8s/sbLxAcyZ9/6
	 guiqkSCCkmc5I3AF+r8rsQnhg9hUxQUaOVfWQ4LFKoh7VbRTWLOlq6zUus3JJ08xp/
	 YpmkhazFq0kYOxhGcF18FPJi43/MpkLT9F/1hUbO8LZixdn9i066ied/HfKzy0Qv+3
	 qU83xV7GU7mmA==
Date: Wed, 9 Dec 2026 15:40:36 +0000
From: Lee Jones <lee@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org,
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org,
	patches@opensource.cirrus.com
Subject: [GIT PULL] Immutable branch between MFD and Soundwire due for the
 v7.5 merge window
Message-ID: <20261209154036.GN12361@kernel.org>
References: <20261116110913.3555209-1-ckeepax@opensource.cirrus.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261116110913.3555209-1-ckeepax@opensource.cirrus.com>

Enjoy!

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-soundwire-v7.5

for you to fetch changes up to 6f651e5c55c0228cb2a26a425cf8251a7a7173bf:

  mfd: cs42l43: Move to core detach helper (2026-12-09 15:39:20 +0000)

----------------------------------------------------------------
Immutable branch between MFD and Soundwire due for the v7.5 merge window
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsZdjIACgkQUa+KL4f8
d2EJcxAAldtvnXIi9Wv/jxpsTHUQExHNewJomSl1I+qhc85xY1k2B9xRPYa57ERF
APmwnMf3cSqJckD81klvANmbl3IaIUyBfkxh3Xx6vTH6WzDcRDINbyLQ5heGEVrV
ISYhv92dJ48dURjfBw6XelLwQaHV+g0v7WMKB3f/zV6lO9WrcjIQEXXz/5PMwUe6
ZD0eA7PGE/42eQqnvoy9R56YRf1ZWw74L4E3HdcuTWs66FjhSAeQbO2taEX2P/kB
syvtBnblybs8Lk0tMgMTjdg5fPBDZlMGIb8/kfd1vsApzmfeuDBlIwx8LlS5TRQP
PesrznSBzVdYVQ59ozxZkILvo0od6enHbNrLIe1mwK/tIqZz+POs/jvsZUnOtIoR
35OZvQD8Tbr8mI3iA499TB82hAPEyGeA4r24jtRLWNDLKzi6LPTEiGnOTZIpvoyE
/FBPAhIPst3fj4fnMm4LM0c3TKyhxqajlsL0TEcxRWajZNohUSEm/Y3QVgdaBvci
UTe6C+wpryZUHkKuY0jRPgojKptLk5R0rYfzW0ooJmnzZ650ePHDVd9Whmhhmbfh
EsWu6RGulla7+tpv+M64mPQtf7Rh4umO4zyDohhJOHpxlxLd8k2gXphRaUJ1+MAc
lNJSUjlaYL4oEdpRy3qXWWvqv6y+jaUSgo31TusddEaEXPFVSlI=
=wD2G
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Charles Keepax (2):
      soundwire: Add a helper function to indicate a device will detach
      mfd: cs42l43: Move to core detach helper

 drivers/mfd/cs42l43-sdw.c     |  2 --
 drivers/mfd/cs42l43.c         | 21 ++++-----------------
 drivers/soundwire/bus.h       |  6 ------
 include/linux/mfd/cs42l43.h   |  1 -
 include/linux/soundwire/sdw.h | 26 ++++++++++++++++++++++++++
 5 files changed, 30 insertions(+), 26 deletions(-)

-- 
Lee Jones
