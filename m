Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490845;
	b=q9tI+Tf76dqlMzCQAIdDekMGDC0mPFIwSd+q9I2whnpe1ZhvlRyE1mKxBUwwexQy+XVP
	 KsVNdhWfQhj3TgKtJngNl/eZeqloHtEVHt9n6S6sH7PtPcFfqIR1p1Serc2VA56B2FzMX
	 ycM+T121c0WHY1UZdWzgUkDvq5HM95IOsV8MvIl9oTeU934HyvitfM9qivYUGeGZ5vQZl
	 PHXLqXggfB9rCw7xRuIAfKhPrqJ9akcZXs09AzXJtgd84nEZAZmAwKgzk3jmmEWctN2KV
	 EaO9fAzkol7qF7mRtCzGsRgy7MZYJ8Si8+0ZhmLGwgqxo84vtdifhQU+cGBBwVPQHNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490845;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=40yGdxF8U0es1bmllJ+0f4rGkAk4Wkb+OnZO+dF41Zs=;
	b=HjqvayocFiEL+Aksxv0lPIqiduE7EJKkQisuHeGY8Hkkud9Xdzr8gb4qNpilfD97u1N2
	 GGyJjHsIk2d5ydoN5j+/Hqyiq00ccOSAmf4ZHtiADD7m4zfiPNWhs4aDOAUDuC4w+lFVl
	 WWG49y7OSw2c3lQgFSp292XCVCu1W1idlwa8y8yj95UNFf5FI8Y0mTNs9ly8AEJSDM6UM
	 BUZz1AIY3gUQUli2s2+eUuJoCNAdGAU4zbkejBEtnL02jfmlxGfwi//u7voM2J7vd8qKx
	 AuhLgzkDoxHp6+1MzNXHQGk29AyYTPVy9Emx3QYWwuia9vwwGbi3LTdj3C5OS4MtLbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQg0MeY6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBED606A31F
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 17:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQg0MeY6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490845;
	b=UU7UHbJUy2+PQbHKVQN7+HOULmWkIdcVnfbF6dCP6o6fz5C0RC6wbXIxKgz4ST7mMgSO
	 2/7+GGViXnO3RPpMoIR/X7KExaqPVre8Hq6xYkUiUn7N3IilXAtA/ncyrBRwPVrXNyyB5
	 6+l40qb0pe/df8tBodvydMUKLHXcWJyfc0tolsPGjMfr4ku/6Jq6WNZNjLA4weks41hSx
	 rtPAe7OMb0ShQMVsKRCNYzmbxwUSMcOLDcQWX2fuskE0ZYNdF6RVZ9grTIwXYuRDUHB1S
	 DUz5M3RWP8EEMuV9LUTEsWqlGaOmae93A6Yfe6X3myaYXuVWrmzrMuhM+FhD7ppDCEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490845;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=40yGdxF8U0es1bmllJ+0f4rGkAk4Wkb+OnZO+dF41Zs=;
	b=SolWwTi1rr2c56lOKjh0BBkwnB3Je0EvbZ9lHGNR4YKgU5y2MdgPG86nf6bfG44o1Bwa
	 4EOQ0fJGAHAxQYT9RkIVyCURM8LDGqHrMrfi987qz0wGIjYOPY83bIzV4qgh3pVIcIopU
	 +R9yRiC9RrZKh01BFkhflAnX0GbK0ukxmpRLw1P48NHdBUn3LbQJvHcbNaSBlts04Qx06
	 gQZZ8LSeQEgmZCubH6UGbsxqLiSXwe9ENWrovGAsmDHkOaCBdb90dtruNxMMulXVhcCdm
	 ezJiSV1t3QJBlgW810Q9GXnHAW5aFhKAHgaltAyPxkYCuFODTpvCPEVgaz3Dv4EJZqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAE841F0092B;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490845;
	bh=40yGdxF8U0es1bmllJ+0f4rGkAk4Wkb+OnZO+dF41Zs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SQg0MeY6wYIBDhaKzNasT8Z9gDqFUqhV8KVi7Va12oEWNEGADSo/09A7+ENujGDqd
	 R8fdWvy1O9Ex/MCPXE4EjxhH1kR/7q457GWVCAqf9VlC9BixPeHH9dSmwAoPDchUaF
	 inkVytDOXVEhKH+hRK50Jijv5mmPdLAcgFITfuPB/cf9YyXYiqiO6tNgCVj/MN+tRz
	 +PoHjzGo9HeBS7vlc7MfODfdp4hCA8lYpnx+K+jEhNoeAS3mrHsRhVSUlP/Z5PKiwy
	 9wXWMH6gKqNXof3IsN+h7TvwbKAL7tKiCVi7PCSDvEtwYBsNQqiJyDrYdxW4hm+OZZ
	 WasJdA1VSvkJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BD8F503D3;
	Sat,  5 Dec 2026 17:14:04 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] ALSA: bebob/oxfw: bound AV/C response walks to the
 response length
Date: Sun, 06 Dec 2026 01:14:02 +0800
Message-Id: <20261206-firewire-avc-bounds-v4-0-d90e91e0088e@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFpGFGsC/yWMwQqDMBBEf0X23AWNwUJ/pfSwSTY1PSRlV60g/
 nuT9jCHN8y8A5QlscKtO0B4S5pKrmAvHfiZ8pMxhcpgejMNpp8wJuFPDdLm0ZU1B8Ux2KsZieJ
 gCerzLRzT/rPeH3/W1b3YL03VFo6U0QllP7dKmwdjEcy8L3CeX4psMziYAAAA
X-Change-ID: 20261206-firewire-avc-bounds-3d4723aaf14a
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
 Clemens Ladisch <clemens@ladisch.de>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Maoyi Xie <maoyixie.tju@gmail.com>, linux-sound@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490842; l=2031;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=DeOWxSSU1eQwU82VyOAUbNK/dSi9vRIm4ggdPm5C8CE=;
 b=b1hRum49zOwTp91TG78rp84P4SalB6Y44eJ2on8dRWjxnTZC3YAUenMMnSvxk/n5bDVmmO0QZ
 rZWhiB2Z19kBXE3PE6zHRA5cXFmgYyp/fqeX0xqsjXRW44C5kUEBpMA
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

The BeBoB and OXFW drivers walk three AV/C responses by counts that the
device puts into the response. None of the walks is checked against the
length of the response. A count that is too large reads past the
response buffer, or later past a stored copy of the format.

Each patch rejects such a response with -EIO. A complete response is
handled as before. The formats in the Griffin FireWave dump at [1] pass
the new check. I found no such dump of a BeBoB device.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Changes in v4:
- Patch 3 replaces patches 3 and 4 of v3. It splits the oxfw format
  parser in two, as Takashi Sakamoto suggested. One parser checks the
  responses from the unit. The other parses the cached formats.
- Patches 1 and 2 are unchanged.

v3: https://lore.kernel.org/all/20261202070452.732525-1-maoyixie.tju@gmail.com/
v2: https://lore.kernel.org/all/20261130104949.2216908-1-maoyixie.tju@gmail.com/
v1: https://lore.kernel.org/all/20261125121238.1602172-1-maoyixie.tju@gmail.com/

[1] https://lore.kernel.org/all/543FD6AA.5080004@sakamocchi.jp/

---
Maoyi Xie (3):
      ALSA: bebob: bound the channel position walk to the response length
      ALSA: bebob: bound the stream format entries to the response length
      ALSA: oxfw: bound the stream format entries to the response length

 sound/firewire/bebob/bebob.h         |  2 +-
 sound/firewire/bebob/bebob_command.c |  5 ++--
 sound/firewire/bebob/bebob_stream.c  | 15 ++++++++++--
 sound/firewire/oxfw/oxfw-stream.c    | 47 ++++++++++++++++++++++++++++++++----
 4 files changed, 59 insertions(+), 10 deletions(-)
---
base-commit: 9cef9067672e1bdd71b397264d03515ffed099f7
change-id: 20261206-firewire-avc-bounds-3d4723aaf14a

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


