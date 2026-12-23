Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030547;
	b=bAb22YSLUfqJikJMRB4cnP4Mk6brMFM7T6D33nSnMgf25RoFewpkCKUG5rAKgEftkzEm
	 cqcVi+UjelxOy1is9L6xpLUPwi9odlXz668AVe4UhXOg8LuZR5QYCJ/uGCwIVoshBABVW
	 XE9uoOt6i0zinye6OyVrz2ke+SFF5wc8LbZVhLDIQzcEeiZl6LoLbjkVZuF2CJirtCy1X
	 SlkwWL/LFvxBb4b4Yucsn/5gBfNWmsIQ/c4a+qH/HfYB5cgzpc23brwro8eI4t8ghZjt/
	 2jJmoWIbVXqN1ugs57/NGqABlxrpbMVz0YD6v5miFI4zDhNFmYrXZTwrJklUUwYda5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HYQyjUmuwrOZ8CRJPVy4IHP8ycaiDlixYVvaG80XnEE=;
	b=hhVv58ASgjr0qKUCkno57s2tRYfFE+tTzBq+bBbzF6RCZeI3VqT827r2lL8oTo4UKh2k
	 6DSXN+PmoUmBYl7TRirp0C8F4gh0p9+nF79q101HzZv5mvz/BFnNh6GkOzVJoI3Sv9R/d
	 TBmpKota1lyX7lCVgd4o1D7ysdRKYZgK97RGJbpfDfQj47wuvFCuDhaAVOsL/rXyDgLvb
	 oaI6cWtM6zVbp4uDhABxMa3MN8gDpwyMK+RL7qp/1DsbCUCsErUTLeDwWdV5wPTQ49pDD
	 V/B/DKa+0fn2nyvbq2e1PmLPGh5xD7yLhYxQIeOFNJHeSy+6sVpYFAMtpkLj9M8FtvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRyT8vDM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A15606A31A
	for <linux-sound@vger.kernel.org>; Wed, 23 Dec 2026 12:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRyT8vDM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808751F000D9;
	Wed, 23 Dec 2026 12:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798030546;
	bh=HYQyjUmuwrOZ8CRJPVy4IHP8ycaiDlixYVvaG80XnEE=;
	h=From:To:Cc:Subject:Date;
	b=SRyT8vDMvYqBa8I8PSipBeJdHYG1YhlTPX1VrEBelTiWJMiUVIlU1nWsaLR4PbJsz
	 uPs8YGjx1+hfOOcIqgk9u2pbyOVrYb+/eL8YMNpw8z6ppdO87opPvGIfk3HncQBEdZ
	 LWBef6zLIA/5RcOjneRXvBWFwpVWtpbR/Ah8ODGfRUvs2V2ZU7NfKzQRkP7tm5QlbW
	 8iaEUbFWVPDZM40F/F/eOfe9MuYHr0+hxQP9PDLLWsXHuTQh+FR5NLbH/21D5ck510
	 0ksdbaxHUKZ3lhMwm3JFgifZFySxgxLkoxBvF4BVZPU6ktmLbk4dgjeergHRWqMq3Q
	 +Ms3VTm+C9zhg==
From: Imre Kaloz <kaloz@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Pavel Hofman <pavel.hofman@ivitera.com>
Subject: [PATCH] ALSA: ice1724: Fix forced model selection
Date: Wed, 23 Dec 2026 13:55:42 +0100
Message-ID: <20261223125542.22209-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With model= given, the subsystem ID is not read and eeprom.subvendor
stays 0. The card table loop then accepts any entry with a zero
subvendor regardless of its model, so forcing psc724 or an unknown model
name selects the model-only ooAoo SQ210a entry instead.

Skip entries whose model does not match when a model is given.

Fixes: 52cd0a76fd7e ("ALSA: ice1724 - Support for ooAoo SQ210a")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 sound/pci/ice1712/ice1724.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/pci/ice1712/ice1724.c b/sound/pci/ice1712/ice1724.c
index d4ed7050c533..b1e1d79f34fb 100644
--- a/sound/pci/ice1712/ice1724.c
+++ b/sound/pci/ice1712/ice1724.c
@@ -2285,7 +2285,8 @@ static int snd_vt1724_read_eeprom(struct snd_ice1712 *ice,
 					 "Using board model %s\n",
 				       c->name);
 				ice->eeprom.subvendor = c->subvendor;
-			} else if (c->subvendor != ice->eeprom.subvendor)
+			} else if ((modelname && *modelname) ||
+				   c->subvendor != ice->eeprom.subvendor)
 				continue;
 			ice->card_info = c;
 			if (!c->eeprom_size || !c->eeprom_data)

base-commit: e1aff4d4241057636394751508e633a92f1cbbab
-- 
2.47.3

