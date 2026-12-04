Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389125;
	b=zf3aZLo9BlRQ1rIGag4uCwzx7077qTS57WC9avQZR8PDNFycZFxyqh9z6gnrR52Zty5g
	 lJPN7w0HrIh4yKqihvxmrKQLbh00QEhHrOV9vEISnPZkw1dax9jTef2fZXoZVCvq87o+6
	 fPUw7zytRgJBrdI16HPzRhCzu5JhrSQz6Fit6UW1UWG46U0sDLrd/wsGZVH9X7EbvSrnt
	 EE56a2Ka+TgPkb6q54M6+BVg0V+TaHqfwk4q4MDfSm/y27U7yYhumZyf587/xHFhENGMF
	 Ef+xaeYvXE/9/V3ajLeUo+9ehRrbmNDWlRIok/ks3DwwnkXtsNpy05sJh9uF1djWANQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZoC7SOfaFhmdML9CieZE+wRweb/gha+LQEntzSPB4M=;
	b=xEtJEJ5z+X01GYnNixbuersv87hrHgjYB2l4cqfDaH+EMZyQu360sYQzuVFHXlFfcZVf
	 V6GcND+nOzZhmnjvgmLEDl1Qf6excD4haBCq8mxIlNpIPZlN22LC0m6PVwjmAYZ2bwDzb
	 yq5ijjDRPfzTFaYeo9YJLjgX/R+3Pt6zwPzoXshvJRg/EO2Yq50BxrD9enpGob1AV5lcV
	 +z6/XaFZe3pC9pETT9BfkzaMaK/JQxS1AfWXC5zXCZAPzvj497xnGS4lm02o4HIxJ+pI4
	 9F6/gWfRevM/0YdOHNUYsebgw3X+ZkD2PNjEuIB3ItXYEMbEL1PlMDmBpZu0vm9XI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrXK26d1;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE8606A33A
	for <linux-sound@vger.kernel.org>; Fri,  4 Dec 2026 12:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CE8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rrXK26d1
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so589284a91.3
        for <linux-sound@vger.kernel.org>; Fri, 04 Dec 2026 04:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796389125; x=1796993925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZoC7SOfaFhmdML9CieZE+wRweb/gha+LQEntzSPB4M=;
        b=rrXK26d1Ja8T7idao0iv+ePy1BAcr0osOfHR4kd7B+X30Kd54PPca344jbEC4hOsLL
         kEUZkAlxXQguOFs6lXdvN0yJgmowV+9s3Yu78BTwrTUp0eF/yk/uOpPgo4UCnG1zqIL1
         YmihMsMI40T2JZkTP4sLg3y/3lH6nhC8XWoY5VsDci5iUMPWTP4qeEv3N13PDxql8m0m
         gG7ImXNjBprYNhGdosNV4UxCC/GFQZd3bxePh6I8EMuww7fizoScjYsGt83Ri+cqRsp8
         OF9thuFPxkRHRItFcV2OvbAefqXcqJlpot1dy6AAiqEuE5104Lpa5m1qqmzSahMxPnVj
         1x7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796389125; x=1796993925;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZoC7SOfaFhmdML9CieZE+wRweb/gha+LQEntzSPB4M=;
        b=DV+flHffwySjHaEg/gqmIgbZZF6n6jL8N4DA7uOozAzu7xZpNyFYbHxcjMZYpPUT8r
         KOeJYIet4xagM7OBlngXu9Gj1vGzU4Wty09CxK2sA6EmnCjqHGCKh2mNF0Osu2jN4inD
         LTWfBntC5TTK/usS1+hx3T3vF3+sx2vH9yIRfEiQ2fFqwKgq4HKihelEFTIje/8jGyJK
         VIcUeaT5vxdcMn4kpJ+s0OVuSJzXjmurX9h1FheGbcR7pApTLTj+D2gkpNCbrBDK+5Kg
         AgzHReVJ0wYQZt6yCEh7+MO6xRNiNHkwDuyZzmgr/tj0uVsa0EWtxhJg4G9pR7FeFaBK
         uXJQ==
X-Forwarded-Encrypted: i=1; AL+hErGlZgX3CMdt9m6VN2/iM7aHnMcAyeBY5TRfEjsLnTnyrsmtEp5TZd4sfyCCeEL2X9+WEhEFxSOTtgdsgg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGSYx28CcuxyOkGz78ZwwYy01U1GKEwPAPPVFEraUCZu6NWayn6
	szpb879Z/u4CqLS1ZtqBjRWW05op/W4XrYed9hXZMqVe7pOPM6s/ZgI3
X-Gm-Gg: AZFdTZcipYig8tKDx0sLegtqqNUAJzrgc7W/kB+oZmNLicuqOTcRjFDsYdW2kkVq34g
	tQrwxxjMm0LZV7eV56sVK4BrO3LMXvjhWQs17dq3HNFxSBV7nhdZpFTbLlV6VtCZxzQ7N089o5Z
	Sp0PchMFGbm0KDT+getqE+Up2KWlLkNtXPHcHKPIUwke0hetttWm7vvsrWXNfXCmv2+20dseWhk
	W9K1Xf63qgx+vuofqFt9N8Ipu2WNilqZfzPpmWxIwtiMvGrLjUIDZYvA7P/tvop+xehJ+CqBMO/
	MaTfgoN8pbyCrsCftJsgPRlIVdlCgJhiqQ75qrZMj4vdvIbLDlbcl0+aGNiVpFyLBJc3mmkPoEz
	cpJnR++D+cJKcokdiHkNwlBIkmLmHQwAdVDqagWNBKWYy8YuWhgI2SUN/9yIGQ/YRXdJqnjCnG9
	/iR3HuygpkujUrtdq447Nuzi0qMAwwVXa9l1usXm4jvyEX5b6yDg2Qga0wQqe07goxsgqJt2Imq
	eEMDXvZUfBS80tFL/zMsZqkkWQ+64zXKRRvPwl8WmsoVggc7kLV6nUTDIQk/J4JmDQP8IGaZxG/
	LwEw9XDdaJ0KANnDIUzby/kgEjKiJ+EWjhFhG4c/WvgmW6pAuN1OX5LVL+wl5pOhHp6tBlBDnXk
	BFqsslD4TOtQqSUA6rO9/Y6U=
X-Received: by 2002:a17:90b:2652:b0:3ac:8446:c1b5 with SMTP id 98e67ed59e1d1-3b5e067d7bfmr1810252a91.31.1796389124837;
        Fri, 04 Dec 2026 04:58:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm9268717a91.16.2026.12.04.04.58.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:58:44 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 0/4] ASoC: codecs: handle component match allocation failures
Date: Fri,  4 Dec 2026 20:58:33 +0800
Message-ID: <20261204125837.81419-1-zhiqizhangg@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi,

I found the same low-memory error handling bug in four Qualcomm codec
drivers. component_match_add_release() reports allocation failures by
storing an ERR_PTR in the caller supplied match pointer, but these
drivers did not check that state before passing the pointer to
component_master_add_with_match().

The failed add also does not take ownership of the current OF node
reference, so each patch drops the rx or tx node reference that was not
transferred to a match entry before returning the allocation error.

The wcd938x driver also selects its optional us/euro mux before adding
the SoundWire component matches, so that patch releases the selected mux
state on the new probe-failure exits.

I kept the fixes per driver so each patch has a small, local ownership
change. The wcd938x patch additionally shares the existing mux deselect
path for probe failure and remove cleanup.

I checked the series with scripts/checkpatch.pl --strict.

Changes in v2:
- Release the optional wcd938x us/euro mux on probe failure after it has
  been selected.
- Reuse a shared wcd938x mux deselect helper and clear mux_setup_done
  after deselect.

AI assistance disclosure: I found the bugs. Codex modified the code.
I reviewed the changes.

Zhiqi Zhang (4):
  ASoC: codecs: pm4125: check component match allocation
  ASoC: codecs: wcd937x: check component match allocation
  ASoC: codecs: wcd938x: check component match allocation
  ASoC: codecs: wcd939x: check component match allocation

 sound/soc/codecs/pm4125.c  | 13 +++++++++++++
 sound/soc/codecs/wcd937x.c | 13 +++++++++++++
 sound/soc/codecs/wcd938x.c | 35 +++++++++++++++++++++++++++++------
 sound/soc/codecs/wcd939x.c | 13 +++++++++++++
 4 files changed, 68 insertions(+), 6 deletions(-)

-- 
2.54.0 (Apple Git-157)

