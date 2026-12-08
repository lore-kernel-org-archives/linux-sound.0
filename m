Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728662;
	b=nEJI5bAcfmVknKj076D1sPotyNyfRIP4kjaitzwg9upU1QvtAZ/mODWufTCbu4Ym1suO
	 nCIXtkvw7eY8arv9pur44/59W/sYk0sDGzNHH2bSPGUc/sLodAns0+HbYElNWOC/Qlsfb
	 2JjRYPY1hofNAxDZkuKL4+gJGIgIdWJYJzeBFhXMd7VcdAV2F+5lQz5hZGCL2J1XsqUcC
	 tmeFhnkM0pXF/iW5NslkgZ1cGgPosihXXSco8G/D2jRf4dJQV8WlLk2yqt2S64AabPmYh
	 oPkLYJGxQj1ROviTqRbtLQOU0gjI//hN4br3ICmrlC+zDtgdgWL10jXAp4deMdzkWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JxvstXd1BYLoMvmchvrd4NLJklglZfnTqfd33NzRuWE=;
	b=ewHbCs3WyMhUBKI8rWsS9ZC6hmghr7aIXDpZEupBgB05T05yEnkK0yIO6Rem6c82AwAq
	 0ubB2AaCTT+Zycpj4P7NfP+BiSrOJifTI/h34NOIiwl+6hezTcdE8UfK3VRB2HVTE+743
	 SSAOOcHTjfrU59IZ9OlMtJCeIjWMrXl0DU1QxFtEx3b7PWdWF7ns1PxIuf58Z6kFLh4Fc
	 h5SigFfqAHfHPfB7nH+nQEswhI3HsmKdx1YhWyKAvklW9Uj2sSsTpm55hCJEwiI9jalb+
	 zn195odhKWCVBCC0Fd+8BfJ7xfuideUmG9oBTzW7JiiQajyYvc+U7PEilWWl4UkmvYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwzEdjga;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC80606A690
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC80606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwzEdjga
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1912191b3a.0
        for <linux-sound@vger.kernel.org>; Tue, 08 Dec 2026 03:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796728661; x=1797333461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JxvstXd1BYLoMvmchvrd4NLJklglZfnTqfd33NzRuWE=;
        b=BwzEdjgaU4ytHYiyA9vVw3rsyoTO5Oedaax9qxADvpy1F0ibeK3EJfMAnaEKwLyjQX
         uKEI35F1gJh0rICdtWeuYVgxXlh0M2OwGfZ+nq9W3pavKJVzx8lR3UmQpxLuJrtDx25N
         8pg4Yh/2GqJbNvn+EU/q2h0sCvJW2qSzlYV2o/uKvtbsyIwNCJqvdHnZsfxzCCFcnwYU
         YhjIhejcaAG3MJdRP4zuh2vuG/n6+kRJqIuVp4/uumNY6BxnMuB4Pl2hr2OjoTl3gcy0
         RLLD5FjvlWlKe497FgrpWsgafkV6cOmhOQ7UCLJj799qOcuac7K5CXYr/SeB8tSpAtGr
         CPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728661; x=1797333461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JxvstXd1BYLoMvmchvrd4NLJklglZfnTqfd33NzRuWE=;
        b=NPimOLAPjbH8OPJkqY7tvrxsEyVq8wpYin4vTN+ehVUFNeguKtrgATamtMK9NP3kyb
         0IEPwJLldaxf/zCwhZsLEhig9CSLF9bZDuq847HHVkd7+kkeGWI3gofvqu1upr1dnRsb
         NmjCX8I1g6KDJKUzqjCkMpqPOG/cD1hRBzxFSWEz4F5JuZDHtZaF8HvoDJAm5tuxDmNP
         4SusKYazXJaveyUEl/46Y1mQxXWpVRwlIX2lqBmp8jHWMBsRdsYYgn51dqZ+Q5hr+OTF
         eVx2cuTOb03zlzJVHP7g/ywPD82jUQnaRAREI0FQBbG+usNotUZASs7JzE0TeNTU7SG2
         S9hQ==
X-Forwarded-Encrypted: i=1; AL+hErFziJbUclWhWW/8Jnsva2fW18DX2lNT2jxKa3G+ToJBhsNlRl3pOmcEDbo3LnZtCuTHXYErdhLpuq42ig==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qPHF8nNO6Ew2o0Wg2wsKruBxn0zr6QTrnCMek02QJWwoJCOGa
	BJwCzC7TNQC5GQoPVgSGNHq5pqKjk0dlmw8ZztDDHzYIaFOdIRYiKrxV
X-Gm-Gg: AZFdTZfwnEtHoG1yFRHxBl9IQmVe09rAPv4nvZCMMM+maPGPKKigIBQsbVtfNbCP4QO
	7zjnsnGrKfw39W0iZtXzvJTgPKutRNMi0Qo9w3ORM2o0hiFccJS7TAWrTQqxqlKh/NhYDAlcXYn
	0++GC8QI81jnGNkFgKfc20VmRtniYYLTPz1Dn6r4Fi23BOS1egQIpIuGjrz3AVmpxqUdeqfQsrk
	rnUczY9RXq3ugOZksU7V9UXjJvqD0Dm/akACzX65h6GnQ9dBo/tm5AAXQTlu0F5uAzG7OcuWsxn
	GnKgA9T0NnfPx+DZhAih4DvrJ7UInSudxJidEi6O8jty6qKuga6hQjWpR3DsY0VpUKzFHKaTV0p
	JT8+p1WcsgNoEdXt19+mvjFkR6mKj6zLro8pXgKiGsruUg7r3Ll64RsbjZmNgXvfS0SIQ4JWb+7
	7YJHCEpVbi2P837mpEFM51F3bmAICfdI04BFC4zzVyNY0i2K0xyJqTLBRzxVSSX8XETmZ5cArCe
	SeGrGK2/pRrueZVUK40fmpiH7clULRVa+yIEcqyaTO18/AjAMlMkCTwDPZN5GQyEA7na3Gr5A3b
	R5eL+XODM/ekOWiGw7ttQmuvFnsHAWP/JqMxqOytTyra5Dnf+lL4qrg9lf6ueQxsF7q+ehMxnU4
	PTgtb2ZbHYQ7oO0MGc5/7szaNUxSvwNCvb+K6c5K8cykTodNM6/nWwjxmxzCZ9Masu3ckm1CViO
	Wz2uy0YNs=
X-Received: by 2002:a05:6a00:4f84:b0:8e0:467b:9b2d with SMTP id d2e1a72fcca58-8e0467ba98cmr7792883b3a.21.1796728661039;
        Tue, 08 Dec 2026 03:17:41 -0800 (PST)
Received: from localhost.localdomain (bb121-7-41-33.singnet.com.sg. [121.7.41.33])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3495432b3a.26.2026.12.08.03.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:17:40 -0800 (PST)
From: Wong Steve <shyckless@gmail.com>
To: broonie@kernel.org,
	lgirdwood@gmail.com
Cc: hansg@kernel.org,
	cezary.rojewski@intel.com,
	liam.r.girdwood@linux.intel.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	kai.vehmanen@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] ASoC: Intel: bytcht_es8316: Disable jack detection on exit
Date: Tue,  8 Dec 2026 19:17:15 +0800
Message-ID: <20261208111717.1433-3-shyckless@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261208111717.1433-1-shyckless@gmail.com>
References: <20261208111717.1433-1-shyckless@gmail.com>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

byt_cht_es8316_init() enables jack detection on the codec with
snd_soc_component_set_jack(). The driver clears the jack again on
suspend, but not in its exit callback. The ASoC core used to call
set_jack(NULL) when removing a component, until commit 7db53c21b1c3
("ASoC: core: Remove invalid snd_soc_component_set_jack call"). Since
then the machine driver has to do it.

Without it, the es8316 keeps its jack interrupt enabled and reports to
priv->jack after the card is unbound, when the snd_jack behind it has
been freed, and after the machine driver is unbound, when priv->jack
itself has been freed.

Clear the jack in the exit callback, before MCLK is disabled.

Fixes: 7db53c21b1c3 ("ASoC: core: Remove invalid snd_soc_component_set_jack call")
Cc: stable@vger.kernel.org
Suggested-by: Hans de Goede <hansg@kernel.org>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 sound/soc/intel/boards/bytcht_es8316.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/intel/boards/bytcht_es8316.c b/sound/soc/intel/boards/bytcht_es8316.c
index dff8c25e5c14..9759af0b03e1 100644
--- a/sound/soc/intel/boards/bytcht_es8316.c
+++ b/sound/soc/intel/boards/bytcht_es8316.c
@@ -268,9 +268,11 @@ err_disable_mclk:
 
 static void byt_cht_es8316_exit(struct snd_soc_pcm_runtime *runtime)
 {
+	struct snd_soc_component *codec = snd_soc_rtd_to_codec(runtime, 0)->component;
 	struct snd_soc_card *card = runtime->card;
 	struct byt_cht_es8316_private *priv = snd_soc_card_get_drvdata(card);
 
+	snd_soc_component_set_jack(codec, NULL, NULL);
 	byt_cht_es8316_disable_mclk(priv);
 }
 
-- 
2.55.0.windows.5

