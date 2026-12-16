Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433791;
	b=0wdyzgHBXOoWwryJ469DUv8HVNBbIQY5LE0i7Q4obZM5D/nMtw6FP/whwWJxzD0VwAtP
	 zcLcAfyR07DIEo4D8+Vee1Q91lPOmRo9OCz+gxQYwKILgskj/fb2J1v0gU4/isO7Eu8l1
	 pYmA2mihI+sPEobK3whf8JwCGwRLp+qALDHt3p2NerpL267i3TQRexBjFSzWR2pIBAguC
	 yMB5Zdm+lRydSdZcNv2Em+P4jf6LSS208PufWXj9cL/aMHtp8MImTmzoP8WqzX0/s70qT
	 1HYt3+r/8xho60mtDJkxiMmicLEfEiBugJFNkFzlEWwqrrB6YU84DqEq2j+Ythw2q4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pUk01S+bZFCFxbYO+j0IAtKFZ1VLqfWtYTe4ad8vVwE=;
	b=VpyTXWGCByn3llgzEFYITajN2gkLhbT+i68OSHRTpBJm7U5/sixmIKXXiieujhTMUe7q
	 nmcGyTwJz+Q+kEosW5Hb/PTjISPyqPpmIsz2/gLTZ0DTgko/z9MKA330yt5FVHYwvr3Uv
	 oiMAAgDh8ll06fIqnvsNn2WD9wqUfA6frODoW0u4khCqW+9IZhYz/aK4rlYjLlAA51+1f
	 JCM58XwwGIAbXoFbZvlNXT8mNs//YCw4Bacbela6SaVUmyHmMrJsgyY15UTefIiBk/cTy
	 AP3CVDovSwKqIz6+HULxkqLm090pSMzWgNEs+mQr5MvkQP6AhlIcZzfjMpXqeaZn27A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY+SfF3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5D8606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 15:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XY+SfF3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840DE1F01562;
	Wed, 16 Dec 2026 15:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433791;
	bh=pUk01S+bZFCFxbYO+j0IAtKFZ1VLqfWtYTe4ad8vVwE=;
	h=From:To:Cc:Subject:Date;
	b=XY+SfF3HhQ55oM/U5P+zTffQwaS2jd1p9+bob2uKGBLHeuoPRovswk4DhC+bt4vRS
	 AHwsaBsmSTx7cVqSE4O5yd/p2foVIWrsDnUWYazpcFJSZuT5CFkzlm0/94bh+wZxqT
	 khDcmkratOYjF0nD8Qr8fwPoPv9UTYoZdD5egPR7Wk6J92gIkC3KInp2UitQWqNeHf
	 bYuzEUGo34hHiRohkug7uIku4LjYg7ycWnj8oL0TKM2zXJPXhPHVxCW67HuprxifkB
	 xlWzu7cCjeXbsNSh4ugI7tUIbQKSejflDrXiUe0la4/OjTD1odeq2x3WiI9huRbNYD
	 8XTc7HufZ5y8A==
From: Mark Brown <broonie@kernel.org>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>
Subject: [GIT PULL] ASoC: Fixes for v7.4
Message-Id: <179743377519.1234006.6702916290938719693.b4-pr@b4>
Date: Wed, 16 Dec 2026 15:09:35 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2208; i=broonie@kernel.org;
 h=from:subject:message-id; bh=RBVBgvd79/bqytfzBWHAp6d7/QQ/TSNfloTNxpIU4Ds=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVVu45v4fFpiC6fcHjXbHNZY73GCxnLKz5E/HyacmZZ
 8dM9hVpdJSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiGh2MDJ1+J5WuuteZvszb
 q6YXU+iqcvgc24Kyf6ea3KxLbnTwZDMydFzakLwn+Gxe44SlKZsv/W87uWypTqiIol3ixmkpwuk
 XGAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The following changes since commit 3bb8ef7119298ae3e24cc787d719dd79b60546e1:

  ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-fix-v7.4-rc7

for you to fetch changes up to 13ad872349939d516e1ffd3d7d81ff7fb6b9b91e:

  ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P (2026-12-15 15:15:53 +0000)

----------------------------------------------------------------
ASoC: Fixes for v7.4

A small collection of driver specific fixes and quirks, plus one core
fix for missing volume limits with some SoundWire controls which was
needed to implement a quirk to protect speakers on ASUS UX5406AA
laptops.

----------------------------------------------------------------
Bard Liao (2):
      ASoC: Intel: soc-acpi-intel-rpl-match: add rt722 l0 support
      ASoC: Intel: sof_sdw: Add quirk for HP OMEN 16 board 8A4D

Clark Wallace (1):
      ASoC: amd: yc: Add DMI quirk for Acer Aspire AG14-21P

Derek J. Clark (1):
      ASoC: amd: acp-config: Add DMI override for MSI Claw A8 BZ2EM

Maciej Strozek (2):
      ASoC: ops: Fix volume limit for SX controls
      ASoC: sdw_utils: cs42l43: Limit headphone volume on ASUS UX5406AA

Mark Brown (1):
      ASoC: Limit CS42L43 headphone volume on ASUS UX5406AA

Shengjiu Wang (1):
      ASoC: fsl_sai: Enter cache-only mode before disabling clocks

Valery Teslenko (1):
      ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9

 sound/soc/amd/acp-config.c                        |  7 ++++
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c     |  6 ++-
 sound/soc/amd/yc/acp6x-mach.c                     |  7 ++++
 sound/soc/fsl/fsl_sai.c                           |  5 ++-
 sound/soc/intel/boards/sof_sdw.c                  | 10 +++++
 sound/soc/intel/common/soc-acpi-intel-rpl-match.c | 45 +++++++++++++++++++++++
 sound/soc/sdw_utils/soc_sdw_cs42l43.c             | 11 ++++++
 sound/soc/soc-ops.c                               |  9 ++++-
 8 files changed, 95 insertions(+), 5 deletions(-)

-- 
Mark Brown <broonie@kernel.org>

