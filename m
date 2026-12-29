Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525111;
	b=Pb6wWxaRVXhXEjkkmAFfbBdP0PH/SrfvkWBAjEZn7+2PAtwcJjAc3WyR4/SgRAphc1Zo
	 HIcXt3GP9k4aVfkZh1qVcfHCuO25Nbd0JMl9VBokeQHIV4u7RjxS/eKGPmRUn2/15ohte
	 nWWlbWfZLby+lLC4EsiikTVKYhep+Az287mSV4YSKY41Ool/ueKzWPvzZxTuO243Lm6Td
	 FvyfrNw6ac0IQlPR8IuB2QaUYz6TVQfXhJe6NqZJ4Syg0/b+/Tx5HW735EuLw983qTWdJ
	 thzT9OLb8fp+MozpDGX0zNYPQQdMeVxAvT8qaKaaPTOkAqo3TlnKS12PDInPjco8JWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525111;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BXzAL3gtStQtQmvPY2NGJOM8zKlec5eZhenrYK0SncM=;
	b=mM9EvXbnayAeNPK4TFRCIkBBPqx0x/4rqremzZvqtMw6wmXQWNx5gNudWLOjWCAGmxZm
	 0BW318vqqujDMogIdL7skKFYDeuNIcxkl3dUO57brQClgXx0obSl6+drMXabzuOOud7V0
	 wP13ZM6lpqPM8oNoNsuq9tRNmAdJ0ksl6vr8m+jaEm2Gu2d0YxbE8nHuRCbA119ZYGcZO
	 qnza+3E3gY8uAtcySlTDkI5VmqRHJNxs9BKXjN3RyMr+BMshDZfiWfbsZx+4GuhMoQGZ6
	 +xrkVgg+u0aBdNrH+wT5knLsCXP6PhlnKJL5alRZ5B1hv/xvYdIOo6+Z911rULWWbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p9pzcZH2;
	arc=none smtp.remote-ip=162.62.57.64
Received: from out162-62-57-64.mail.qq.com (out162-62-57-64.mail.qq.com [162.62.57.64])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDA6606A31F
	for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 06:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=p9pzcZH2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798525103; bh=BXzAL3gtStQtQmvPY2NGJOM8zKlec5eZhenrYK0SncM=;
	h=From:To:Cc:Subject:Date;
	b=p9pzcZH2TSW99dxRvu2qfs5+Q7bEINR0RsO3CmMHpPoikVPhUmU+ZoktvTBWajvWP
	 UCSQBcmrMAryDn9HqBQhUhC6y8kddyVANRO3UNVFyMWCL1fhhcV4dJ+3iquKyqPkS5
	 L3AN111cEbArTHdEaRmTFxY+Ol1UWy1BD4FaoVH0=
Received: from localhost.localdomain ([157.119.172.167])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 49585A0C; Tue, 29 Dec 2026 14:18:21 +0800
X-QQ-mid: xmsmtpt1798525101tuwsvl601
Message-ID: <tencent_06869F3A2CA3277466B7D7A218A042A31407@qq.com>
X-QQ-XMAILINFO: MhK4DKsBP06ir+wM0pHCYYxuHCdYHpn7hD7UdRlPdyRLqdF/okkwIuuBIvj8eT
	 K880rvQtybuKQChL40yCMqIqBGA5k80daQ4AqN6n+qJpWvkrBvhNpEG3SUluAq8400qSfdFB3usM
	 sUZ9PuhEfMo8nO76Uk6/WOMf/CNpVFUJVqLXrXUb0DhscpmJbDysHILUlENdG/MOOJNyBjq++jsL
	 8fmOYL+76di//ZKoawCNJdjBD4LooGNF8NvAKWhRNdx303dM3tW3b4YadSbABlP9nezh4fzT6pgH
	 dqCW2Q6k29T4udOvrs1ZWYOsIgXj/zn0P/NIFJvTK666Oacs8e6V994rucAmWdL4N0L3EcNwXY9y
	 bw4jTfvpGEkmsd4wa8FpnkhP/NlWk+CnyfhbQByXQtCKjEpJ40B7Uu1Yk6vOkwL4rbS2U+vm8xjF
	 Hl5OunSSKptogTFrFmK8nUKztEUPPw/c/FZv8Sd8Vc+3V6TrSuOwNuVxZGMO7fnqpEZPx8FSnBIt
	 v3S23r7BEy3EA4MtI3NmCXeM0fEsfRjtl2Yn3mHUjm6E9Kj5tIo2YvrX/DH9GpP38aBx/1WkikWh
	 zLoHeNK20wfNxvzRfHbga1UhKZ8+/Sti/rxUDSpGOGjXuMrPGuWqfBFBX6i3yIFnJujm/BniR9n7
	 vF/aLGLExW0iPab537d6LrDfcEUBw9B7kUChcmI0rdH0O8kDgF2UQE8N496Xw6HNIXoa2uEba4mY
	 MnSL7NKWiLdEgL1MyyFFOem1tCH0N1VJ12SoSVhU/4Xpnqo7WR6k3ITh+jVqNFw+mTdCHXJMDM5L
	 wa4pjXXMi6dHYmlRG0Jfl27GtfVK3z3IpxR+JwaNAP+Gg+yA54L71e/B9GT/N+ks46nfhQkJeRQy
	 rS476vS3LRnKUqfSOtjOcg23q2Lvh0JlW47tHcLLplM9PgfM651CBg96FLsNJoXIAN5r3W7FKbQC
	 bXwbX/AG+XnHoeW1yuh2xdX1dRG5AKAifBmCyaU+LFWCR6sTnT4qQ+gZRaNxHwfgtMW9KNQnakk/
	 SmjQnjzi2E8EdIA/O3fwfiG4hhrxIxm7XH05QQVyNYd3jj+SL9MVQLOjXTJx7dcY/EqyQRtbum3c
	 65EyyT
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Xianzhao Yang <xzyangplus@qq.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Add quirk for MSI GE73VR
Date: Tue, 29 Dec 2026 14:18:21 +0800
X-OQ-MSGID: <20261229061821.185294-1-xzyangplus@qq.com>
X-Mailer: git-send-email 2.25.1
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

The MSI GE73VR 7RE (ALC1220, subsystem 0x1462:0x11f9) has very quiet
and muffled headphone output with the default pin/mixer setup. The
headphone jack gets a usable signal only from the speaker mixer path,
so unmuting the speaker control makes the headphones work but also
enables the internal speakers.

The ALC1220_FIXUP_CLEVO_P950 fixup fixes the routing, matching the
sister MSI GE63 model already using it. Add a quirk entry for the
GE73VR.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222438
Signed-off-by: Xianzhao Yang <xzyangplus@qq.com>
---
 sound/hda/codecs/realtek/alc882.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc882.c b/sound/hda/codecs/realtek/alc882.c
index cf8d3c48e..0edd4c0ef 100644
--- a/sound/hda/codecs/realtek/alc882.c
+++ b/sound/hda/codecs/realtek/alc882.c
@@ -667,6 +667,7 @@ static const struct hda_quirk alc882_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1458, 0xa0ce, "Gigabyte X570 Aorus Xtreme", ALC1220_FIXUP_GB_X570),
 	SND_PCI_QUIRK(0x1458, 0xa0d5, "Gigabyte X570S Aorus Master", ALC1220_FIXUP_GB_X570),
 	SND_PCI_QUIRK(0x1462, 0x11f7, "MSI-GE63", ALC1220_FIXUP_CLEVO_P950),
+	SND_PCI_QUIRK(0x1462, 0x11f9, "MSI-GE73VR", ALC1220_FIXUP_CLEVO_P950),
 	SND_PCI_QUIRK(0x1462, 0x1228, "MSI-GP63", ALC1220_FIXUP_CLEVO_P950),
 	SND_PCI_QUIRK(0x1462, 0x1229, "MSI-GP73", ALC1220_FIXUP_CLEVO_P950),
 	SND_PCI_QUIRK(0x1462, 0x1275, "MSI-GL63", ALC1220_FIXUP_CLEVO_P950),
-- 
2.25.1

