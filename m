Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610294;
	b=Ve5/NsNe0eG3fEdMeXF4wt3dXoZt+FT5hAwB0zYSGTPoWHCSMjyjot0A8pZPwXsfPxl7
	 xYqD+CseBvJzsYssXb2By/nC+yJses+FNCBEZeWU7t14KLMniIneCi59XOrwam8Eq1BV0
	 jfggPIIuJpSpZcVH56RULhM/f5MQ9rliqLQtC4Vn7N7sdr7WPWPgHNM/FJ+T9pA2xHPW1
	 AkgRJdDJdqqX5JrqcXY1eLSWfagqYORtGJA1cZh9uGmuhVon2QJ/Ler+1iDmy7qk0hCUB
	 Rd1sq5r2I3PYJ8i23CfDXkW6LPkAdbZ8ogaJl8oME9UBNxWk/EjHmH8eOm19jJfb2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rs+WPDZ9z9thxPtk2bYS1HlnFZuzN+ibvO5YSVzHwy0=;
	b=Hdu88MOGyDJlrXyIyAYvuOp5EA9r4q+KBoBA5nB4kI0mPZ3Sa3vIaWjBOJCKiEXFV+eY
	 B8sS+TYCefnHnBc4boqQI8DZiDNmf8u4n0Mqy712XNvPKhHiQZMsEE84yxNNWf1aNWqTy
	 x1Vle3GoCr3cWigzn4A748rFBEzt6EtcBarG0AyXpetkqaS14yKu+igGVOMqJZGeosfto
	 L6p/wKbFX7xFkx9R8q1s9OhDhNXZNgfZM3IEiwi1UA3y4Sn2R7bv1gcqsvzDvU6yrIc6t
	 bl/7abv+wmfGDuU8hUbDYd4j8GECVMX+hA/WgOBE6QyOa0HqIZ14ak49DkKVvPStgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rW1flEhj;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048BB606A31F
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 05:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rW1flEhj
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso11586934eec.1
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 21:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610293; x=1799215093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rs+WPDZ9z9thxPtk2bYS1HlnFZuzN+ibvO5YSVzHwy0=;
        b=rW1flEhjZaLHPMY8+t2c3obWD6sXfauiO2HJDTUtFXc0elCqcBewsHWl3W1K1WaeNr
         OTc782wUHdgfZzx8wEQF10p1qEArmTs1vwnVnm5JPq0m7ki1SPnMZgOxWazWNKsZC9Ci
         EyjBt+MXgJ64wvLAAuvvsIyKuqogn0tgwxSmxk5VBkVvaWN5nttGbGMLmlosuzAzbCJV
         SANw4uLj3fCrYlZHnr+eUA/82sqbicxGAmQSg7Qh99G/ep4e48mGTlDXrgcaugF6YjzP
         CiDBF/M/YrLHtO6txTDc8LL5vAiPDbGKKHZ5XLoTT0HIh5QIw8l+qOy6kgWl8P8V8l77
         VaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610293; x=1799215093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rs+WPDZ9z9thxPtk2bYS1HlnFZuzN+ibvO5YSVzHwy0=;
        b=2Toe25qVrePTjqIPK5DtnzSf0jJHvse9M18zCoglCIAyGyGn/rKwEVTRFiLl+FASLf
         /AyxgqgapG3uZm4O5x/VwUKo4mHq2hGKU1vK9TtkTq6tDBfARjFoc36R2HPJfByKsOIw
         sXQ2IB9A2ss/KeT4VOiQkmPmMScHzDKP0bVIk2xgOY96qqjmhFNBnUUSRIXLRvyrNDAr
         AkLwrtBe3H8bPQDewUbtfC68MBsO+B2XfTLAtMxzr9gXEedH/dxZnzvGJlHvHd7OPhfZ
         x5zc6vTeSXST+5HA+imAduXkiH/hlCBDQc8GDc41A0xBREn0lRX3janbDc3sBsBxWaDL
         fY4A==
X-Forwarded-Encrypted: i=1; AL+hErEp1QFt3GcqKJImennLEdIrmtKq5SOXVv4R8EtE3h7YcKkQ0zZIbWX8fguAdubFe1g4DdRXEHbmdLGvAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgmQ1IG3EvQbo+BYQjj2sDfIFE4vGDIREd2Csy7Igq67yjfpCR
	zdNz6B6qLzH7y1GDVDfVy89N+byxI4jbNGoshTSPNOtIHjanNa6bAvyq
X-Gm-Gg: AZFdTZcNGxJa1kg915CIzz1WRaqlxuugpElfIvcEDfN5w2jaJjfxLupyBxo/wu3rLJC
	ZFALPBnARMNVjke7FVXHp4AuHnZHGtm+bS8gkU/E33azism3GvvCuKoJpQfXj/hoQQTlip6aWRT
	3vYSY1k5nyOn4kjtwiaSzMKsGrrjMXnCB1zuXNgBgSwOFJ+mXqzqqibF0v0ATdwrMJ0MtFToMG5
	sxw+oqEY2vd7+de/R41mGJyuAAs+oNh61zpbfNBdeIC6lBSTvbi3s1LRSUS0l0sbEslr0kcIm3e
	X519D2hVlc7QxXZrn/tk6hk1PlJBdiB4mA5QAASFS8J13clJQcm+FO4oymX9k1h3BFQD3PHs8PX
	vtJlqmJTk4eK3AYQ6LexQb8WbLaLmQrrLIZJOI8XrvLVQ2wwkgM9R7Bg88mcy/OK1SI9l05C1pF
	kBzvOH41w/idqq53vXbyBwHXDiVAaTmZZ8yRm++QkZNNxwDnaey06M8vXhkDlCo7HAoTlStVjOq
	92KJvuxXdWteAxEfdcbVolBzY098M8B1fHSt0pJSEt8ndwRN70HIEyMSU4T85nqzQpkIZGksC0w
	30nNYH0x7MjhY9EI8gjsFY0+4Vjv2mRT+7ix2JCm6LbaP+RGBhZSwlFu8KUQh7g/i+0j6c6f3NK
	eDE2c10GxhvAwNDJTx2FtGSPBXPv+aFwo0UcDrW8D46zrRUQilR5YwzRr
X-Received: by 2002:a05:7300:f692:b0:38a:cc6b:bbbe with SMTP id 5a478bee46e88-38b2788a73emr38049929eec.18.1798610292883;
        Tue, 29 Dec 2026 21:58:12 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:12 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: [PATCH v3 0/5] ASoC: rt711/712/721/722-sdca: clear jack on card teardown
Date: Wed, 30 Dec 2026 13:57:53 +0800
Message-ID: <20261230055803.9701-1-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The RT SDCA codecs can remain bound after the machine card is removed.
Fix jack teardown for rt711, rt712, rt721 and rt722, with a core
preparation patch so component jacks are detached before card cleanup.

Changes in v3:
- Rework the soc-card preparation to track attached jacks and only detach
  components whose driver opts in with jack_cleanup_on_unbind, and detach
  them before clearing card->instantiated so DAPM sync still happens.
- Serialize SDCA jack state, interrupt masks, jack init, work handlers and
  first_hw_init transitions with disable_irq_lock.
- Keep runtime PM enabled through component release using devres and drop
  pm_runtime_disable() from the SoundWire .remove callbacks.
- Clear software jack state on runtime PM or IRQ I/O errors, clear the
  rt722 GE trigger bit on disable, and reset rt721 last_real_JD and
  impedance-sensing state on teardown.
- Do not re-enable SDCA interrupt masks on system resume when no jack is
  attached.
- Link to v2: https://lore.kernel.org/linux-sound/20261227020107.258375-1-cnfourt@gmail.com/

All affected files were compile-tested. Hardware validation was done on
RT721 (ASUS ProArt PX13 HN7306EA): the reproducer triggers the
snd_jack_report() NULL dereference on an unfixed 7.4 kernel and completes
without an Oops or hang with this series.

Some code and changelog text were prepared with assistance from an AI
coding assistant. The submitter reviewed all changes, built and tested the
affected drivers.

Gris Ge (5):
  ASoC: soc-card: clear component jacks before card cleanup
  ASoC: rt711-sdca: clear jack on card teardown
  ASoC: rt712-sdca: clear jack on card teardown
  ASoC: rt721-sdca: clear jack on card teardown
  ASoC: rt722-sdca: clear jack on card teardown

 include/sound/soc-component.h     |   6 ++
 sound/soc/codecs/rt711-sdca-sdw.c |  48 +++++----
 sound/soc/codecs/rt711-sdca.c     | 161 ++++++++++++++++++++--------
 sound/soc/codecs/rt711-sdca.h     |   7 ++
 sound/soc/codecs/rt712-sdca-sdw.c |  49 +++++----
 sound/soc/codecs/rt712-sdca.c     | 163 ++++++++++++++++++++--------
 sound/soc/codecs/rt712-sdca.h     |   7 ++
 sound/soc/codecs/rt721-sdca-sdw.c |  59 ++++++-----
 sound/soc/codecs/rt721-sdca.c     | 169 +++++++++++++++++++++++-------
 sound/soc/codecs/rt721-sdca.h     |  12 +++
 sound/soc/codecs/rt722-sdca-sdw.c |  49 +++++----
 sound/soc/codecs/rt722-sdca.c     | 158 ++++++++++++++++++++++------
 sound/soc/codecs/rt722-sdca.h     |   8 ++
 sound/soc/soc-card.c              |  15 +++
 sound/soc/soc-component.c         |   5 +-
 15 files changed, 660 insertions(+), 256 deletions(-)

-- 
2.98.0

