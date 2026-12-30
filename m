Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610298;
	b=WHt3UaFyVgP4bKTjYqUc/fgYasody0qTFWS9IHiDYyAmkLskGLfT/OnAd+nFdtGAkblI
	 +tfdFfiXCfZkku2eXJs47blulvN8S3BFfFFqMl9F4hS2cQ3vatof1zuK9UUi2DYpDysyK
	 9L3LHiMOVHlbOhH6dBnXxbrKyAgmkkz3i1NT1SZU5zvC+RIKSfZgTGCsReAgihG3r1yF7
	 uMvzxhcN3XxNsYYM8GZt4Vz1lyszT3G1LjZ+sXwf1yDkNaG9tugl9key4jYjfOYgVhUFd
	 0tdJcJJYHcB5cSbA672dmYVwkUxTnPLs0EjBn0h/xbS2VW9RFy8uZh8vfwuhITh6enQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3pypV3etwYIRHf//R1X3aQL7iXttILGNVIfoHL4vd4=;
	b=IJDqwbCBNXWmWjW1rBcyeJGnNgLUpSFwGRWwmCTf6jZj0pmuX2SoOR4Fz6Q12zoZJFIE
	 GzYdJ0gPSVSgbIKrmPLMVxLGm5JFaSM924jjw55ytlcrNzQIw8jPatt13g56OHLE8mf8B
	 TjkAgKksx38NlVvyp7yNxzkbiBSoh9SRwftCs+0k6uhAgCAGwXscRQ5f4Zv4YyXWFbczS
	 TVXvGebT58YzRrm3K+GaeOToXhVq6t/38GJrIUEfexJCOiI8AiuZhWpinjzMeJ348SHYC
	 JaOHYbRj5DAzvpaj7vQJEA16SW/1NAv4c/oDJE+VN3oZzvtOrS/XUprk4WzwRGb/zCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzJmcI51;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D17D606A335
	for <linux-sound@vger.kernel.org>; Wed, 30 Dec 2026 05:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D17D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vzJmcI51
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so10561991eec.1
        for <linux-sound@vger.kernel.org>; Tue, 29 Dec 2026 21:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798610296; x=1799215096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A3pypV3etwYIRHf//R1X3aQL7iXttILGNVIfoHL4vd4=;
        b=vzJmcI51f240CQSFtf1rquc8amDO5Qp8H1VfwPeXBXGHa+YI+xlQKuGV+85d2HL/z2
         putQ/sCVkd+ICcY2dQlM7O4gsd+dbtKWHP3EuOJjvXBI89N3BGL20AtpVFLpDM2YgVGX
         pANXE7CJ4DCJmTi1RT19i0M8gzz4C+s+W5WcGhJ1uw9xcCRQ1QODPas9xBkCKoxk1vd9
         ByUvpkWLsuzJ5QLZxYlQ8celqalgHbDRuhblV3Uo1qrAkS235TqrwM2vJi6KdOIFO+QV
         rNYYDe3TGEVtdnGXeaWEvXraSTkvGzLZoB+fvSDdUud0g0Q78a0+y51rDy8SPcg8hVRs
         q7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798610296; x=1799215096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A3pypV3etwYIRHf//R1X3aQL7iXttILGNVIfoHL4vd4=;
        b=cnBDLDnlOL7LXLB+2E9hUSe6M9jpUpE8Yy0gq0PcUupsn4ntWBG4eu4RjxMKqMFBzP
         z886jsvNKj3dNvxhMN/fBjz7VSWzwXp3n9gTqviD/9WuZuqlc/azMWZ7qPZ/ULSUvhYM
         lc/Hb6KV/Brjq63FuW6hOEYVY9dM6IqFdTxNacr9dYZ77gtVUwTufiuACxFI/cWeJH01
         bABgQBupWn9VIPq7nL5YphhR/mco7Ffgyoy3/L4vwCkx2eomIw/60MomgQWi/QstB+rb
         6e7oNNK0ktz+PCPaVcZYTTK373YMlx7o+jUMaYAV3xe58/mmsl9kyHQYpCv3tlQ/0Xcf
         plPw==
X-Forwarded-Encrypted: i=1; AL+hErGO2sT5vrTomySKlR/GlDDQ+pLlJ2QJRmY9ZzpTjUP2A4tlTxEIHCPaWe2pnAeWHSZ7PZnXM02V0CKNUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXBYNSLciGwnWdkV35O1/AzfJJ2F+Nf4BC5+E81L7+/YQaNZv4
	8ZruV5aD9tq1Gc1qI0GkgV3B+9tPkBPHtWcn4qVFLaaF8SjH3w/LnqSO
X-Gm-Gg: AZFdTZexZQ5mwm4DIx6ODfckuko7f1GNVrXfAKGFNXmnJMuU61dS2ZpJXSTtxC3QKMX
	welSwZsXdpsGUzodsIrMkfXxdHWyVkenOdDaX5uABc8afzaL23O51jH//LHe473LHIOlt4bYA80
	yI1gCb5bKBBcKR2uGyAmzxo2euDl6pecgrK1PcGw7Sl91gTVx91YIg9a0pbh0V+CIifL2L4yxlx
	rEcN5Pzrcb+z29A+dcEw1dAjNmCaa99gGZ0Erh9hEt5CIm45X0ok1SupV4CB5yz62hX2dR0N1/9
	EuO0t0rN5MJ8T4imjFuVsHubXvRY3Hd9JREmDTQwHxLRZoLzaETvnH9W8A7LpTQiwlJJsdvykEr
	udZPrOevEfoIxnsHsgci5CBzITtqbmZQ0aBqrqvhdfT5dVTnHULFlUwqTKw4YO0ezya9FkTkbCZ
	IX4m8FDf13jICcAWyOjvrSpPZnQbwOhmRJuZ2fWqArEm6uWVAs8nbHVl/GNP7p1ly0UQWU56XBc
	84L8lIy+yG7M2V3CEs/kVyt0XUomGhrNlsY06qQTYeF+v9Nw95sPWmAx/mR6TnUla/vET7ojXqJ
	avPWRazj4362r/OAMuDxiD014S3NZY84d+pKykIVUfloWk0hAgANlKzc5CVP12x8C1c8RfLuobx
	1hZomKdmQd6oRGjehOvyKOlwR340isoZXaow=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr34775628eec.12.1798610296385;
        Tue, 29 Dec 2026 21:58:16 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm106907158c88.8.2026.12.29.21.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:58:16 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Gris Ge <cnfourt@gmail.com>,
	Oder Chiou <oder_chiou@realtek.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] ASoC: soc-card: clear component jacks before card cleanup
Date: Wed, 30 Dec 2026 13:57:54 +0800
Message-ID: <20261230055803.9701-2-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230055803.9701-1-cnfourt@gmail.com>
References: <20261230055803.9701-1-cnfourt@gmail.com>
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

Codecs can outlive the machine card and keep a pointer to a card-owned
snd_soc_jack. Card cleanup calls snd_card_disconnect_sync() before
component driver .remove() callbacks run, so delayed codec jack work can
still call snd_soc_jack_report() through an unregistered input device or
DAPM state freed while other components are removed.

Track jacks registered through snd_soc_component_set_jack() and detach
only components whose driver opts in with jack_cleanup_on_unbind and has
a jack attached. This avoids calling set_jack(NULL) on drivers that do
not implement idempotent NULL handling.

Detach jacks while card->instantiated is still set so DAPM changes
requested by codec set_jack(NULL) handlers are synced, and before card
cleanup disconnects the card-owned jacks and DAPM state.

Cc: stable@vger.kernel.org
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
 include/sound/soc-component.h |  6 ++++++
 sound/soc/soc-card.c          | 15 +++++++++++++++
 sound/soc/soc-component.c     |  5 ++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/include/sound/soc-component.h b/include/sound/soc-component.h
index a662ff446ab1..8e3c8bc4272c 100644
--- a/include/sound/soc-component.h
+++ b/include/sound/soc-component.h
@@ -195,6 +195,11 @@ struct snd_soc_component_driver {
 	 */
 	unsigned int endianness:1;
 	unsigned int legacy_dai_naming:1;
+	/*
+	 * Driver handles set_jack(component, NULL, NULL) safely/idempotently
+	 * and wants attached jacks detached before card cleanup.
+	 */
+	unsigned int jack_cleanup_on_unbind:1;
 
 	/* use DAI link PCM ID as PCM device number */
 	unsigned int use_dai_pcm_id:1;
@@ -231,6 +236,7 @@ struct snd_soc_component {
 	const struct snd_soc_component_driver *driver;
 
 	struct regmap *regmap;
+	struct snd_soc_jack *jack;
 
 	struct mutex io_mutex;
 
diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
index 5cb6d11ce60c..84ff12e3e90f 100644
--- a/sound/soc/soc-card.c
+++ b/sound/soc/soc-card.c
@@ -923,7 +923,22 @@ static void snd_soc_remove_device_links(struct snd_soc_card *card)
 
 void snd_soc_card_unbind(struct snd_soc_card *card, bool reuse)
 {
+	struct snd_soc_component *component;
+
 	if (snd_soc_card_is_instantiated(card)) {
+		/*
+		 * Disable component jack detection while the card-owned jacks,
+		 * their input devices and the DAPM widgets are still alive.
+		 * Codec jack work must not report through those resources once
+		 * card cleanup starts disconnecting them. Only detach drivers
+		 * that opted in and actually have a jack attached.
+		 */
+		for_each_card_components(card, component)
+			if (component->driver->set_jack &&
+			    component->driver->jack_cleanup_on_unbind &&
+			    READ_ONCE(component->jack))
+				snd_soc_component_set_jack(component, NULL, NULL);
+
 		card->instantiated = false;
 
 		snd_soc_remove_device_links(card);
diff --git a/sound/soc/soc-component.c b/sound/soc/soc-component.c
index 09a62078a561..ce5705f56000 100644
--- a/sound/soc/soc-component.c
+++ b/sound/soc/soc-component.c
@@ -350,8 +350,11 @@ int snd_soc_component_set_jack(struct snd_soc_component *component,
 {
 	int ret = -ENOTSUPP;
 
-	if (component->driver->set_jack)
+	if (component->driver->set_jack) {
 		ret = component->driver->set_jack(component, jack, data);
+		if (!ret)
+			WRITE_ONCE(component->jack, jack);
+	}
 
 	return soc_component_ret(component, ret);
 }
-- 
2.98.0

