Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913590;
	b=XuOA/Os21WwX8MgviPe4E7Gi/+uVJQvgyaTmne+GBoeL9r+AlvJ+B8jin35Xz6Q9xFVx
	 9WIh/I35dwsr7Qli98XyTFr/UCR8hGXtMHKNf2VcReQXwGe6cKsh+OxbGwLJyyohOprDt
	 aESIOL6yhLUGHB4AUun4Dv0qVa9xJEDw1wCEiMFMfVY/gGxhNO6WhZqU5yIyv+39FJ3L4
	 lJZP0FCzHX4aGvSB3rPiuVPK6Xp9klBDVJhAhyAtsZKX7hI3M27/6bYDk92zVXvPHrzhH
	 gl30dqOcHB8upF+t1ZD62Fq+hhs/DYiuFuUy4UaKrmbns/K6kz7OoRCtlyu+OpAqrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=s7AkaPlxKqQ1XrQ08u1RbntERDJ0boRXTIKekJhpkKs=;
	b=xwWAKh06AWlewesY3t1+a64TG6WBcNg9hGQQPH3cqtST6eO2K7WJIr2odSurvJRNWSuQ
	 BvKYwmLWAmybnnem06KK0Aoo5KD2LvZy0xBfNKwKGD+rM8QVHWTZbFg/UPTVb4gD60fTn
	 75OtHJpU8hDAvCT8XpfOBLj/b+PE26ScIYNIjZQ1FQ9LnL7rvkA7lg5tkqA5B2yktMZtl
	 K15UgLZoFJwpzeel7FcN4pVnGEh7GoAKKozJ1QsbK83LSORa9EkLQxrkTWo3s3IOSgU+g
	 Y1Smko0XtSi6+2nqVK/NN8YGBrufK23osTKevEuWBxGUgVETH4sxU1xL1Qg2YCiGRCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=atIBdqjN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87D7606A690
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B87D7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=atIBdqjN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1581171f8f.0
        for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913588; x=1797518388; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7AkaPlxKqQ1XrQ08u1RbntERDJ0boRXTIKekJhpkKs=;
        b=atIBdqjNjE13mvDsWR8rwsQPtYAZbfs3U0emVQ0nqMFbHgcm9ZBKJ2APHBctBuP//e
         DzA3kQY9oKaKCF1QbKWjuzROH9aUh3M5qYkg8DWMOfrRWsmwHritOZInobqOLP0PcMJp
         W+veSRn0CFhi9iqmR7UKrmehbMQGB4EfYh4sMy+AZmYcU030v1cpPeu4REl/Xi6TrF52
         hf52tbopWJVbOXuzwDnhhUd+/LjQWPDUFGwSXco4Nzu8rPYJbeLnwmd0gv5kJeox9zZS
         lN8LSdMOIA06gkxDebnALpfxE4hm72bbPgkpUDJ7SCuOhgSCIpBAWzOnOK5+3jl2w0VQ
         eeJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913588; x=1797518388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s7AkaPlxKqQ1XrQ08u1RbntERDJ0boRXTIKekJhpkKs=;
        b=Z+WfmFZq6JlxIBUUwGjNCSDf2+WazoA0EHqE7qMicqklbzjCoQ9LsmQP70vzJtfPX5
         cw+dcDBj1igd1kQigYQTqveyUn0Bc2BKyLmqm4JSv81d6CDd/JYnQcsnqfcqWBHbN7kL
         o2BQ2ccMtNJtCB9fM+XJqtsxAcbKEVwITCiE8QDuxQQcncTcImIPWvMd4UEQqkASlOZJ
         ZD1uZNsChFFwbzZwN1/p22MIcyayTtRoKTZWPQHqJfAJNwZL/ThflRzhhjWLiYmN0nTm
         1PLO7Yh89iu5Rn0bpoyNyO09btS1Kc6jthYMw/4VImMWpnsleZ2KAYqieejeq+VxpTTM
         8bog==
X-Gm-Message-State: AB4q+uEeNjaM3yZ2ULZwpd/rNevJBi2bP4EGQJgQ6DtG1U3kPbiyfOET
	6rzBcjMVxwJvr/vP1Uukvq7Zk6VueuYVyhCvZVpDCGHkYxwXtFSqYthrPzOBdByJyu8=
X-Gm-Gg: AZFdTZcwVNf9reSYYRKn3b5l4Uou4sFu3YRwyw/76/W/mOqdsz9/13xEBHqJWHlewyf
	1s5vLnzkfxYYcqEz8zoSZvZmUSz6waMFoNW7qU+nvAWqz4G1Li2hnJiHs+VCQvDNSxSUTmm9nHT
	BvfPE/9vs5YZl4YTdzYcu6LcbGDry6TU+F43yYz5JM18q7C++gN8CpHMTWLkNZz8N7IYanC/H5a
	Kys+Xzcj+ithyLftFGHEe119AB7jFDyQfNW+/zdqb4N1kfo+p3IIzwqaN+R3ndyj1XOlmiQFJZJ
	KX6lX68cEKZo37IAiNgRAJIBY6anWXjvOV7MniyXCfSU1Fnp+OwAWBa4NQV/W0N7FI7vSWQ3YPg
	CefZ3yesUFRBbJZQLOcNLKLj46XauCVsZUJt4qxLHmnQTntEtNv7RtKxGPoOI6yDQ38ta8WH+4j
	EfiQgL6phMObVY1a/6nRdBgQ1eZ4vmWXeWzwYCMUy5HSHqeDoyxY0Bb5lRPwLHQVINvMIAM0Nsw
	drBJ6YDQeM+EYYFVlsiAr4jv2P+mqyqNs71GzJkh3DTYao828O2vX7+ORMiDybKpwUksgPef/wm
	riZHiRTXGXjhrbsKB6iXa9u7NhXNzSFswJ1x1N+V8Wbftbei3w==
X-Received: by 2002:a5d:650b:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4e04b96b792mr8681473f8f.57.1796913587728;
        Thu, 10 Dec 2026 06:39:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:37 +0100
Subject: [PATCH 14/14] ASoC: qcom: lpass-cpu: register the platform before
 the cpu dais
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-14-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cSxGqZY4NzB6ndB4AGSY39+DZ8fixGzXi8pqVcxZgTA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmmAaerX4aKPWE6PlpCcNktakbnJtDA/d7Iw68N
 dr7JcYiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pgAKCRB33NvayMhJ0Ya0D/
 9AVeVgx1RDzMja7kEDK0KGqgNGqOWGH3HJAFeGELeizltGI60d19L8VZjLTUctoogxPZhYTSLX2dk6
 iKPZ0jhYOO1LN/mJRVOinQBoOvvkWZqdUySjCkw3UoBXEKZ0VmxOAg/yZwPO7VTl01WtEVFrXzUwgw
 3y/cKhe05UbFjCO03JJHeyRwZU32DzCxtHUnjZDHuwDTrymj0FHwfT69fc3piF79prqxVcwz7xiKJA
 YXl9ktJlOFe4IltCWVed0T3wePwjvQRnn8IbPiL/Wl0FUgwe4vwXIzDtzt3fbXdiE4//Buf7V7BUED
 5SgxT91kn4jMVjHICQvrZ5WnDjMfjISLLsdRYfH8zAAp5FL8IbCP1hoycJT90XoAZsH7wsj8wmgzgz
 loIe0QC7n33bOP0f6cR3wvkysWDb7/YS3SHtrjKAL7VHs+g1ZQzCSjOtC5lxwN1+x6ukChDnAHlQAX
 3bPEhQnktMERumZr/gvBB1IDpzJovW/aE7Szmn6AuwyA6VTEJdKXj1CJqa4/yitPgMMhUhsIpwgfeH
 Qq3owacWafGXJvjxTLSMWVejJ9sU9Lhba4Qrv14r5vxR7lRTifCtXGUhVdkxGvSkH50tsLCQkujzLw
 DaSP0IQ8ntuGwon0RLSBZEMvHgjporUexsbwmHc/oZWvBBNDn17IQQQE1kAQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPM buffers offsets used by the cpu dais ops to select the codec_mem
clock are allocated in asoc_qcom_lpass_platform_register(), but the cpu
dais component is registered before, so a card can bind and call the cpu
dais ops before the offsets are allocated.

Register the platform component first so the offsets are always valid
when the cpu dais become available.

Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Fixes: 7b72e26ec56c ("ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 357756282dc8..19a5f0902764 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1529,6 +1529,13 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 			return ret;
 		}
 	}
+
+	ret = asoc_qcom_lpass_platform_register(pdev);
+	if (ret) {
+		dev_err(dev, "error registering platform driver: %d\n", ret);
+		goto err;
+	}
+
 	ret = devm_snd_soc_register_component(dev,
 					      &lpass_cpu_comp_driver,
 					      variant->dai_driver,
@@ -1538,12 +1545,6 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	ret = asoc_qcom_lpass_platform_register(pdev);
-	if (ret) {
-		dev_err(dev, "error registering platform driver: %d\n", ret);
-		goto err;
-	}
-
 err:
 	return ret;
 }

-- 
2.34.1

