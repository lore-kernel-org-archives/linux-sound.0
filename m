Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035802;
	b=oWmN7rgzr7UXHXEKTcV6/++Y874T1GYTyK3pmQfe8vMysbqZu11biTCzgmE3k/jkoqdC
	 wV/rmRnl50cAmhNyIym9rDOB1cg9IHMO6vqg4Olp0vVzywxyLNpyBLByRLBpIrW5ASREm
	 l0jA85PdbPV2mAudkDtVJC6TMEE1QET5wNxmciKpPuzZ42xgRMVwYFb+yUqehawHWAaLS
	 lAk4z1nnqj2sxI5V8maaxFKlpLUMDgwjohSW4n49wYl7F9UnLpKUiWIBDKQmEdK81IFbs
	 l4Crsm3QEZBWrirgS7fNAWpIfRS/+vH7m585E3M7DvNi84hpLIP2vlaMYh3YUfKeDJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDQJ5vtEMNyTQHGNGruXwofMNC0h1VK3JicPx2lFaNs=;
	b=WqeTBLCnVHrPScJGRDG5JOCi0sORA4CqCucRZOBbH5hmUEpsf/lpnmyzHF26+8Ty3+c6
	 LldQ/EHrHHy5jNLFV6pCqrR/RzcBA6z5/g++lxjtO1i3ARhM2hJ2v5DJEnVa1agzIE5ca
	 b5AgS1H8qwBgb4acUzY+gBLJO0SGHYb5/v8uVqxFXLVux9DSFUIWZ7HjRO0L3ZBNEQ7pJ
	 6hh6vPeANqpVjoXTcO8e8VLFIJmMa8o101g8oyDlBa95RhvgmbRnc06e6IpHyQHTL3pqm
	 xAjCZ6fjTdSQnB8D/plS8sgOvLWAm+bR5xQ9E9fuM0R9xX+9IW0qonwaY+Tg/ThZD2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vvw4jvUf;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945BC606A33D
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945BC606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vvw4jvUf
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso6750276a12.2
        for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 02:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035801; x=1796640601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDQJ5vtEMNyTQHGNGruXwofMNC0h1VK3JicPx2lFaNs=;
        b=Vvw4jvUfAmq0VF/+cm7CfqN6AObwI45qJgL54CBO7/5ljZR0JnBJtp/IYzzEgEkdTW
         YARYUjwZONRu4MQaTavqfjO2wMeWwlLLHx/lrzsbDkA9A4zaKerYms12Jd5qJF2lH/DG
         6QV3H8C66II1ice54xEO0qy3QRNEBURW6v3rAmchIwLfXDBojzy7ovMvHTA3HCn/NmhN
         im0t65f8eQz9gM24L8XiQoaLYw9idLIhxR78oUptjnFNGsLkXBq+ig0bGmoQ+uBMbOMz
         Is0Enn9wSJzrvXTS0IKUcdbcy+s1hjAORU0+ZzMjOfdeIH15rhEZOBtVhl55FtScSalP
         UBwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035801; x=1796640601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDQJ5vtEMNyTQHGNGruXwofMNC0h1VK3JicPx2lFaNs=;
        b=WDjzQQa9dwVWLaJ8WiK0eZCvIFiZCmUdz9fW4mvp4CxCw/8F16PORB17NxEpO8u4Ua
         jFoXk2IJq/SUPYYYPBbywEK/TC6vqpBGfHZ5quj45miQvmLw5QLyeb06IcsOq4nK0T8H
         yxhlSgBN9hOIcZ8lsLk0fLHsXOnXkidm7OJraaZIMLrFfmGFOSTjUoxIPU9vNSBGRlla
         VHbWVl2pqmBI8VZS/swOCF856ZHivTrivXW4lmRyfzRgRviaeuBP/IhDym2EbmVCKrAf
         xz+P+3LvC+Ios7Nwas6OMgDHV2/CK4BMZN3XPrJ3TJYGAVLM+68JbWQFmgymEn2GIL9d
         4YtQ==
X-Forwarded-Encrypted: i=1; AL+hErF8AUyKCI/BCZ+prKjSlHHHJNvDd6Q+szY5z2ksqogsSzk8WB3OYyUEEUnP4NP89AHKLPCCFdm1EpaMFw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Rj8KRmUobyUVJ+rXwGMDip+Rxs8i6S+WW2T2r2WvqveKN6oAY
	r3qAYxS6t/dEqbFpbW+OhE2aZRnt0ydBVIGF1cd6mdPZmbb+TeNFSTnu
X-Gm-Gg: AZFdTZc3aE5+OLpj266h5LhcOWcyWNWHFoNJCDydMbS6xO09X2oIymmRdnins08WJv/
	J3muvaf8NuvEO8LCdIlSnwaJxe78IzmCvNWfYgzSVJvmpYOFWm/akvtu9MlE1KSBIi3vTMEQLC0
	jemMdk1aAXcdQgvdrVNp0870tsq6igtqVEZvDpPcIeveYwaWHdrcdXVhuN+1UC8MR1v51Pzc5sJ
	oJuCoefGJuA1VSV7PIrrk4fGmR1bsY2+68MwCCRQg0BpGWCv/+mGK0KU10DP9wrAa+ShKscjDxy
	+LuLS4lgZ0yNKBeAOL0S6TGYNA2U3Rc/uVOgA+3hGk/7juxQRYURmjkhd6lBUyCaIsaKKCy9JI9
	PAtRrK99nACGaCvqnIEblxsZrtaObw/QmzijtacmSTKp4uiHrWMDhhYBxz7ClkMFnrftQsznewM
	Z3+Vs3mEsx//vjz0Lxxgz50kpb/5tPjA98Ga6WSg1nooAHN4B83u6+CEU5GMv2m8f3HHDSXnstS
	RtsRgOyJARWMQI/cifmb7ePwwuYFJfDZrhhWX6EvJ9Hkim5BA4gLHUILX8NoW4g30IMvUIhBVRH
	O9wb9jpUgB32LeKKOas2B5xlmgcph6iHItVasXK4a8OARrIvRtU7Ow==
X-Received: by 2002:a17:90a:e70c:b0:3ac:aa8d:19ee with SMTP id 98e67ed59e1d1-3b41cafd533mr32532388a91.38.1796035800944;
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad46ef5sm52391623a91.8.2026.11.30.02.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] ALSA: bebob: bound the stream format entries to the response length
Date: Mon, 30 Nov 2026 18:49:48 +0800
Message-Id: <20261130104949.2216908-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104949.2216908-1-maoyixie.tju@gmail.com>
References: <20261130104949.2216908-1-maoyixie.tju@gmail.com>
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

parse_stream_formation() takes the number of two-byte entries of a
stream format from buf[4]. It ignores its len argument. A count of 62
or more can read past the 128-byte buffer. A smaller count can still
read bytes that are not part of the response.

Return -EIO when the entries do not fit into the response.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: eb7b3a056cd8 ("ALSA: bebob: Add commands and connections/streams management")
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v2: No change.

 sound/firewire/bebob/bebob_stream.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/firewire/bebob/bebob_stream.c b/sound/firewire/bebob/bebob_stream.c
index 5850357cb3da..8eceafc70a44 100644
--- a/sound/firewire/bebob/bebob_stream.c
+++ b/sound/firewire/bebob/bebob_stream.c
@@ -730,6 +730,10 @@ parse_stream_formation(u8 *buf, unsigned int len,
 	if (i == ARRAY_SIZE(bridgeco_freq_table))
 		return -ENOSYS;
 
+	/* The entries should be within the response. */
+	if (len < 5 || len < 5 + buf[4] * 2)
+		return -EIO;
+
 	/* Avoid double count by different entries for the same rate. */
 	memset(&formation[i], 0, sizeof(struct snd_bebob_stream_formation));
 
-- 
2.34.1

