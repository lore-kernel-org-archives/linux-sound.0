Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207099;
	b=zABfQRkm6H2u9ftRQnzSNsGAwP9AK/QZPzOXDylXOMcWr9VhXKDyCaq7dx8g9KZNghvJ
	 nv1mKRNESTuQYXHM3lqFbMOuMiqVo6X5klbxBd74t6pAKtDrl4Xi+WTS1pDxg81QJJRB0
	 nU/X40efyjFNJZ0LdSa/eRoRkSQUwR2iOiIvQq3TF/JXDxnJWz/W2auj7YaU7CEIM99wO
	 fr6sZgP3HDeSCVkybCtBs8umWLjXdkPZwCQUBGLbT8ZqxdokMA12HIHnQ0KEPsTuta4eX
	 BmQNAEdVsD//beQTa2t06eeA2bvZETHXS9YBqggNYZzrS/VrMoMq868Dj2WC54TFZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
	b=xeBaqJNwTTJiCxqGvjZaBoht1bnApwKPVf1OwyEdhExPFi+JuQ6Wt0JMhvcQdde7FO8/
	 i7J51y7Twm9YpQVk/EaIHhJvjUjA8ypHhEcn09e8Amb3DTvQGRZp6X/hdogv9pd8JIXyY
	 S4/1aZc65WrDjGEFLSx4aD6cygc3fnbyOBsdJXLWCULC8PwZfmbxh/MalnrP+hOowo85Q
	 0C6rwaLydHsnoT4pAgFm60/HwZWqyjApEuu2tfrGWfLRFmis6dEgMYSNwLEdaAL3j3G4a
	 d/2fetLcMAkW7SDkTUAZZMAmi++5u/zTyN8da1Fswr/wNOO+2VkdSG+VrUyPxIoR25A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6vKNyI1;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6360A606A322
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 10:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6360A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k6vKNyI1
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386cf1041cdso13684632eec.0
        for <linux-sound@vger.kernel.org>; Wed, 02 Dec 2026 02:24:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207098; x=1796811898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
        b=k6vKNyI1AigF675kmpzc885IMG30r31VJ0jLO786dFr3gva5WV0/cR2GVWbqGT/Tt+
         4Cl/SBCNZztwF2eequhlftIxZvzkmmUHPqDmuoS/nYRS4qSElIffhK2wJgBWVyDKgNPg
         TQnkKinfUZFrhtORVQ4jBDiOItyvjiCkc6kEOqDDhCXJOOAB+hhGSt4Ye4U7lc2Kg1a2
         UZ/9GltCvW5cV4JhIa6C0/A7sqdh2becOEfnE3b5X+0A9t1ytBIbOHHbT243Fpfu6mw8
         Y2gsomFOYO0NQB4+X2K5knpFp3SCws+4Q0RF6++M05tLMAEAySe1DFQTNTpjwUW0zEjs
         61zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207098; x=1796811898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9UhrXKkKaAudJ9f2mT/Fdlev45Uybajepy+RF2SP61U=;
        b=SlfAGf+99hIDvO6RVsXDc4fwwbH01Wp9w8L1b0SN30fo1AyX97i9bEav30xCeGdJsl
         L/Qq7Nm6Tz3C4zDtGfoojymOyzc1xeoN3J38rVy2zy3MgM72RbvXLhPcZdt4h3dxu5w5
         4p5sYjYJLxNEaKvL2MXdjjcV7SJxHH15AwNLekY2R55eFud72fTh0xJsIafxFbB39lHN
         ltQyuON9XHN2CG/Mrgv+YXXo8kZfGUdpC96S/+G5PRaasaxixdnptHTo8oQJn+Dgnszf
         ihrRHv4gk8mhQoZ2CuezSrDwyoop+2EzE2SerMiUf0Fy5ajGY/HE1CMptXIPoATVo9mo
         2mrw==
X-Forwarded-Encrypted: i=1; AL+hErFUcrwAw3JKbgX55E2wVMSBYs0hyftn3vojwvHDUTgkvMSKiT3PXv7FrN+Q9+vO6r566KgAfL0wUcAm5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RdFNhwITKT+krapPpfXBM0v+DgGid300TBA3utsOXEZfhSDC3
	hKRLGqHyMa/We98phUUwPOhmyeWVgkS+h8XIgWAvuz4ZmpBqaH4s87bY
X-Gm-Gg: AZFdTZesqLObDKXumTdvKv7UH7KVhBdij/Gisscn+r+SKtPeAkWY4kG7jb4sNtFzD4C
	4I5qam5hISlZ2lSz+qfhywcmRJ5r9lOhoM6+vwgYK9fMekaZQkDadwunXqUdcq/68skC+eGwyjv
	VYKmiZSa4D5IH/v1VuywXAb9pEyVCtn3ybukveZazi7OtehsG2TgDCc/AtHaJzbfvsdkiCpcUt5
	QMzv2op/Pho35qA6YBXPG7HsCWxjdIPpLesWHLfOlgKdfbTEHRYN85fiudimtbVScyDKKHSPQv2
	q1rH5jmu6JZv5fINDcHx9m44YWmcrqzSJiN7+Idvzkl/0+kNeQj9EwvHjhT4VOjcVCG4VN0JWzP
	qTF15LAy7StvzDUAuH3kJg3ajhU/q9ZZkTrt6vj8SdA5OXN5kHtGykVResDj8OVbxp5wqh2ByhQ
	EF0XuJYVoAKVNFrMa1PqcvVQ/gWAfsRo3DxqoNgR1BzDzW6TRD6wCpZHSLLPUT3gfc9sbjhQeuF
	LEUnbJoTvFKkjGIKluIz5VAv5Dtac+uQz7WC9CNE5IiJcqpvHJ6AtbeDJqX5Kh+Fje+gLc3KQ0I
	8h5Ceux6Sk2DqGQnChKWldgCXJ92AkumBFPzNT1ST3yGZg9TAC/C
X-Received: by 2002:a05:7301:d183:b0:386:a728:6c11 with SMTP id 5a478bee46e88-386a72872d3mr33725825eec.17.1796207098396;
        Wed, 02 Dec 2026 02:24:58 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm148606136eec.11.2026.12.02.02.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:24:58 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	cix-kernel-upstream@cixtech.com,
	fugang.duan@cixtech.com,
	gary.yang@cixtech.com,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda: cix-ipbloq: Fix runtime PM handling on probe failure
Date: Wed,  2 Dec 2026 10:23:25 +0000
Message-ID: <20261202102325.4818-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
References: <20261202094026.4432-1-sreekuttan2156239@gmail.com>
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

The driver enables runtime PM before calling
pm_runtime_resume_and_get().

If cix_ipbloq_hda_init() or cix_ipbloq_hda_probe_codec()
fails, the runtime PM usage reference must be released.

However, calling pm_runtime_put_sync() before freeing the
ALSA device can trigger runtime suspend and disable the
controller clocks. The ALSA device cleanup may then access
controller registers while the clocks are disabled.

Disable runtime PM first and keep the controller clocks
enabled while freeing the ALSA device and card. Then balance
the runtime PM reference without triggering runtime suspend
and disable the clocks explicitly.

Also disable runtime PM if pm_runtime_resume_and_get()
fails.

Fixes: d91e9bd10125 ("ALSA: hda: add CIX IPBLOQ HDA controller support")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/hda/controllers/cix-ipbloq.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/sound/hda/controllers/cix-ipbloq.c b/sound/hda/controllers/cix-ipbloq.c
index f73d6216bce3..10ae8729c312 100644
--- a/sound/hda/controllers/cix-ipbloq.c
+++ b/sound/hda/controllers/cix-ipbloq.c
@@ -237,6 +237,7 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	struct cix_ipbloq_hda *hda;
 	struct snd_card *card;
 	struct azx *chip;
+	bool pm_ref = false;
 	int err;
 
 	hda = devm_kzalloc_obj(&pdev->dev, *hda);
@@ -284,21 +285,37 @@ static int cix_ipbloq_hda_probe(struct platform_device *pdev)
 	err = pm_runtime_resume_and_get(hda->dev);
 	if (err < 0) {
 		dev_err(hda->dev, "runtime resume and get failed, err = %d\n", err);
-		goto out_free_device;
+		goto out_pm_disable;
 	}
 
+	pm_ref = true;
+
 	err = cix_ipbloq_hda_init(hda, chip, pdev);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	err = cix_ipbloq_hda_probe_codec(hda);
 	if (err < 0)
-		goto out_free_device;
+		goto out_pm_cleanup;
 
 	pm_runtime_put(hda->dev);
 
 	return 0;
 
+out_pm_cleanup:
+	pm_runtime_disable(hda->dev);
+	snd_device_free(card, chip);
+	snd_card_free(card);
+	if (pm_ref) {
+		pm_runtime_put_noidle(hda->dev);
+		clk_bulk_disable_unprepare(hda->nclocks, hda->clocks);
+	}
+	return err;
+
+out_pm_disable:
+	pm_runtime_disable(hda->dev);
+	goto out_free_device;
+
 out_free_device:
 	snd_device_free(card, chip);
 out_free_card:
-- 
2.55.0

