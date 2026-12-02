Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.133.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185424;
	b=jTZGI0VPhKAJwOY40A2wbK90DPyqqjFoHcD5IENjMsuuVfAT0WN9mLXqDxoyDVrpX1gL
	 RSP6oNfiUcqDhWEUfOtPdVxQg1V/KP+geOLRR96nq4cISgl7yS9vPy6JB3GWdciUgeylh
	 0nyAgtcG/GrVp6YIFHRLSwzcew4Nyqhx8sPhl3D+BdwbUUEHI9nQ5v0I0iU0XSXgv0L5W
	 ADpX8mO8qGSEElYA8i6WfYyb5E+8prST7Q60OKlt/xA+7Ys4NXVXcg6yH+WxmRsczTa+t
	 r/3n+jx9Rs/V+xcUuiYWEaFEF4NUl2T8fJUj5DPsd9yRI1AbaPfl6NpZcAvlKfdT2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185424;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DeNbma0Iz9DGzaUqD2YGtSdTw5GuPkcdiymP6fsCOmY=;
	b=SgX8j9CvPnIfNc7IZFz0oxQFCno0nVpSysrcEkEKNUI4Q7GZRq8+ThQqDgade6zrbUUo
	 JfapMgXT8G9hOQ34Q+F0d1q8WcAhvjdZEJbPwUNza3uk1p+HlJdTzDjujIwxd3+v8sfgj
	 zKXLoJhoDgPVoKaQI/uEafIwtDzrkvUc6YftVYnNQVs08e4QTxDjdThg/BtR61Xg6eKzi
	 BLjDz7GGko/y0Z4OKbT+xSS9CR/apR63AEQF2wXC93ym+/MYcvFFh+qWgKh9VbEFIe7ni
	 0DwnvYiygO2mXGAvYrsgFqLBgtqe6Tfy6bLQmw9NcWcxez+GktIxg9868c/D0pgq3GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YDbTa1XK;
	arc=none smtp.remote-ip=74.6.133.125
Received: from sonic313-15.consmr.mail.bf2.yahoo.com (sonic313-15.consmr.mail.bf2.yahoo.com [74.6.133.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBA9606A32F
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 04:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBA9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YDbTa1XK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185422; bh=DeNbma0Iz9DGzaUqD2YGtSdTw5GuPkcdiymP6fsCOmY=; h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type; b=YDbTa1XKbLMTDdk0OYNRT3hEiGHcciq9HiULFTI8AMnCn2siwirGHM4cvbXouJ9lhjyZdP2Xl+TCuye7O2dC+0BCaaCXKFV8NO9UqNQu/J0/mDuqbi3Jbv8vdlh2Qt+RAzOfL5BDH3RQOfnIwmcLf99NIEfnYuRiiYWKluAXutvEfvOVmImkM5nF+QzP+3bIuaqTJNUCyr3o3zvwXnx02Wp0w0nyShLI5EnyBQlzRV5qqKUtxu+qBGyR1Ac9msc1hHLdT4dxy7hyDHWnJdC+dhGATjdzSnN8BY9y0G44HESGvxoNMTxGa0IyIxfEXqUdGtQQAAVJ/oteD/ecvhg89Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185422; bh=j4iJJlJKEzygCqQDiX24sJrQqxwPdK195qmktLkd2V3=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=ZIk7Zz6/oa3UaIKGA+SkH4YczCvVmFN2QZQtFYT/gsgrKDyC2mSDbedIUeFkuDMzq5Lyj8OkaMK2Du9r23bXijEXqZcCAwYxikmf2NUQ5Qi6g3IoX25hILZK3C9kD8EM36mQ6Ap1FXZY6g1/qHMy/k+1ma4NFTzw9/c95R9JgXsGA56GosaddYanUS3W+K4NPpl0LpX5YAn52dw1gdE5YEfFceHYUmpWisFasRcyq8unz6FsO/+MkNPlmnEhs3r2GGK6jc2O6XPDMYbuXIrh4kdzpKhdxSyzqqwOfiSvdJGfeg1oeR2uOR6GROUH0RK8L2Wvn916Um0UyFkCsi9L1g==
X-YMail-OSG: qESLxGoVM1moh72dlZXy0V1lOptk2aGR4ZyX60oubQLj5re4ZAvlzQtTLermycf
 D5ZkJkcFg8YTE7CORwqx.TzndkrxHivCHPprxGJnpwNiyUfCPOnVuqewrwmIxhCP7aH7oA.eMZ_j
 0JiqM3MuYONxKjs8TsiOigAziyvqwm6jIMaaCSeIe.EIdwpPb0K6qDxNu_z_7Pz5YYFgyAJtv6wg
 vVCHU1qBsG5MoIE..njJTdrlHzcgR4SwtGb_6MzMfDTYjnaW1tPYYWhWUgoER.Tjc2gXB5cJ9Nr1
 eZGtRGhfFrWm0qbM5RTvs04PwBNYnrduk_BT8ij0pXdt6HEGnV3jDDlM8OP1RMwP68zhPPiwaj9F
 leElTQLIWrWJr8KUYY78BQ1Lzyu3PYvdfxn4xtLGc3T3duBcOATa5PeQM89wDKsy13QJWquCg56S
 M9VSYtMdkIMeN77DxcUKll8tJjOz7QN3prHIz0AM5MP7iaAqrNti5Zg8pQM8q6LPgpp8DNAK2XGE
 Iq3Jl1L.M_8nW96OcDWGWQ.8TBxBUp_jmyT.9RUUhwBtgYETqAEIjy6bpAu4lOcxbzifyhamRj_G
 yESazQHbFQKb5jGe8mtNF8AVL0siO47LIde29G3DWxL92YeCqVB91PvsK2E1nZn.ZipFoOf5Vqcy
 EO3DX9A7UF9S3obyllh2I5BYvUK2jfXKBMX_XvfJCb7qsBjlRaNF6ObO1mQNQ0zKnZ7MQjglC91S
 k_fzwgpsNH0SkeCBNKe2uxpm7srjXfZiPivE552f0VW8.Rk945LEkk14U.qRM3qq_8Jqcmpg8px1
 zIamVJFrPTBeefi5eHF6h_bXgaNu2aYdcsipJqZIBtS5g8y4fssmYG3QPoutlBj4tdkZfEpTbwtC
 lm1Ek8X8R20sqbmGTZQx.4DfhaVg4zxeerZ4eugg7F6YXq5YrI1u48ByWdGhr1.kQRrbwFCxhxAM
 lfzCCth_oVXntILnsTcvyY4eLa3e_JfgOYgEP56oq47Q395KUVg0oH441IdB3Ibbej..X2KbdfOh
 ryXx6dO2NVykxQsRtfl6BG23Nze8yuZy1VNJC2Ai3ICqXClBUYpPFkuppxBOKS17m0KQ8WEtNZZh
 DKrgQ8Kh7ypr9c05HQGJZp0xw_Iv0VCl65R8OKL0ILxHGuyNZipcMVGyFFj8jW5bGh_3vBwniC_K
 NCBovYW5Lge.8fnaP9_QETqyGiXI4i7Nj6_M2rOBPHap4SbFiIjRm9M1nWF6jCL6TE06RdOH1.do
 p4c.Xhrlk5nQyKk8b690pi2hs2SAxBNpCP32yOSKwbVYWZWlQoJV4.SY6_EEwUWNI5byFFbz4eSb
 qr3l.4jB8Xb3Z9lB.RGtxzkgJm.R92fl0oiy7xHTecyq68pCValQdd5teSM6eKgrbrtZQX8vtdxI
 haQIIPRwjc7wTniTSBYvaIZHM2p65GdFIb__rh75haFb5a1dhr9ibu4qwe7y3Xx4tJeY0EL7qmKG
 Qc77vpb1Z4hgN3GyY2UplUSC87mGP1LedBIkZefETcSpiG6DsfCaXhWpm6FyvynXDuNj25jLN4o.
 B9ZwGdePjvIAyjWuqbG_1FJ_nPy8gD1fAGlYzEPwCJNt4o4sNmbdzQ2wAdilp_THd_z924aP66qi
 9khVUFs1iHpE2GAuxOkVd8gAf7HS7_7R.Sqs20gcgoIvKpHXQNd5mRpFqlm83ZmYUH1bS.htv5jO
 oziVILUnCfUZ_nb.033Z16wZ._G9JJKtkQVDVTZzjEf6bwKC8Z2rZmtv4hk7bd4jP31gk6H9p_0i
 wwMam1xHGuIXL_iEvqGsKGAMyhTf1J7dDbQk6ljQ9zCLQxR2OQniewXmxgH0mgI3Si.zhXZ7esks
 j2BRSIXM9RRktSnunMG46B8VPwBSSZ3edWrDuR_pgbjh5VLJNOkWLHeSp8LEXzXml3dXgO0Ml8Hu
 xAU3F4N9FhuGgQOj0A0KNOUEeE4EWF1H1vL4ppWgTuPnEpdxLMum7Ptta8oXtty0kpIw7VjyQSud
 RRGFDCXcvEC3Xai9gPvmQWV2G9TtpbIUQm4aUXBQKXDcdvWO7mzFkkR1ZPODuUe4S1SEyQwEadt4
 8JqqaX8wGk4FhhkuFXJz3P9NOyLg9lg1Bt84hvu3Ouj.WjzhnpyBKwh0UOuNGcCLkZtAqM7lDpaX
 tHSl6Hpwq4n3jT8wL1PYRglC9KKnmo9AfeLKpVQ4erfLpKP6yABdobCn.Bu1fMHQzz2Bf_cfgjYI
 r7zuetPs8.du0qfD1hMhF6r4vLTM2oNGP4e7FV_Oso3jcaNnFq9y.dAhkf0gnoAIro94pwC3PWta
 PJ_i1hCST4u2NCMfKmMM-
X-Sonic-MF: <miles.ramage@yahoo.com>
X-Sonic-ID: a1162f31-621f-46d3-b211-998710fea978
Received: from sonic.gate.mail.ne1.yahoo.com by sonic313.consmr.mail.bf2.yahoo.com with HTTP; Wed, 2 Dec 2026 04:23:42 +0000
Received: by hermes--production-ne1-768f77cf86-d49lr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b4832c03f7603fc3738aaf23d9537159;
          Wed, 02 Dec 2026 04:23:37 +0000 (UTC)
From: Miles Ramage <miles.ramage@yahoo.com>
To: Nicholas Johnson <nicholas.johnson-opensource@outlook.com.au>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jamie Steele <steele.jamie1991@gmail.com>,
	Miles Ramage <miles.ramage@yahoo.com>
Subject: [RFC PATCH 4/5] ALSA: quantum: preallocate enough buffer for two full periods
Date: Tue,  1 Dec 2026 22:22:30 -0600
Message-ID: <20261202042231.42930-5-miles.ramage@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202042231.42930-1-miles.ramage@yahoo.com>
References: <59ad0f62-dd4c-4d42-b50a-ab91bf469fb7@gmail.com>
 <20261202042231.42930-1-miles.ramage@yahoo.com>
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

ALSA limits the buffer to the preallocated size, 64 KiB. That is 630
frames at 26 channels and 910 at 18, so a client asking for 512-frame
periods cannot get two of them, and hw_params fails:

  speaker-test -D hw:Quantum2626 -c 18 -r 96000 -F S32_LE
  Buffer size range from 64 to 910
  ...
  Setting of hwparams failed: Invalid argument

Preallocate 2 MiB per substream. That covers the ~250 ms buffers the
vendor Windows driver uses in every speed band (12032 frames x 26
channels at 48 kHz, 24064 x 18 at 96 kHz, 48128 x 8 at 192 kHz).

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Miles Ramage <miles.ramage@yahoo.com>
---
 sound/pci/quantum/quantum_pcm.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/pci/quantum/quantum_pcm.c b/sound/pci/quantum/quantum_pcm.c
index 5575072..2891974 100644
--- a/sound/pci/quantum/quantum_pcm.c
+++ b/sound/pci/quantum/quantum_pcm.c
@@ -644,8 +644,14 @@ int snd_quantum_pcm_new(struct quantum_chip *chip)
 	snd_pcm_set_ops(pcm, SNDRV_PCM_STREAM_CAPTURE,
 			&quantum_ops);
 
+	/*
+	 * ALSA caps the buffer at the preallocated size. 64 KiB allowed only
+	 * 630 frames at 26 channels and 910 at 18, too few for two 512-frame
+	 * periods. 2 MiB covers the ~250 ms buffers the vendor driver uses in
+	 * every speed band.
+	 */
 	snd_pcm_lib_preallocate_pages_for_all(pcm, SNDRV_DMA_TYPE_DEV_SG,
-					      &chip->pci->dev, 64 * 1024,
+					      &chip->pci->dev, 2 * 1024 * 1024,
 					      16 * 1024 * 1024);
 
 	return 0;
-- 
2.56.1

