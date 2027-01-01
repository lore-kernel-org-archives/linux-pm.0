Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790340;
	b=bxNvStDFh3d+QViKfAgyhuXeyDLcJScdBL+UIJekL65eNxPvfG/wZqBDlCPoNdW9vUWn
	 +7cbR32AHIGjTTN2VzU8ObZzl9DFV33uBliQNUZKgl4UMhfivCDpR4jHeLE4X99ui4vFd
	 G+MIa8HpOlIkHm9z+xA+6k30aQHakwL/xSkxvRUuqbozg7AvMcZFIWeU8Ys69k8/DdwIp
	 Zynqfo0+L94tbNfn/X46vIqbEfEET0eaCQmldsE062OCiqohYsmjYj40K6nRxdCzeGJwT
	 apXCmwBz8DtNZ9Jkh1EiM3xlOvAvk/h8F21nl5VnRJO6L09rMQOV7fk4IpuHgUahCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c+1q3fvXeYjxRBxSOOUJ7qxeKo7AhX6IWBXWcW/pKz0=;
	b=MRrQaAIm3u4WcklzqX1SyAFniPqqXtkIQn0JJ2qKu2y0jsfFLU3y6cQYoawMoqBSI5Dx
	 a3C8WnWovc9eN39g5qkDlYHFn3l0WSO2OzNY11kEVa5FlGt+A/dpssQjSYK06GM4faWmm
	 r2zPU9onO2h30EtoeIRRGjsdAM+mQhrU37DorPfWQxeGsXdGM1iAKnTeuqPW88xr+ljRs
	 uFSWD3NXZhdiatMHjJo+pzlsyjypcuq3SJw/Gpsp8nZggoSga2X3irrpydxHPULh5nfx1
	 mIoZETcGUaFNYU12nJsWQnyvwFp6djgdlVnTdOAhSoGByRAQvy2KbL3kwpcLrsyf9Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeaHZmbB;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7550606A31F
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 07:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7550606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeaHZmbB
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c3a4fd233bso68455491fa.3
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 23:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790338; x=1799395138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1q3fvXeYjxRBxSOOUJ7qxeKo7AhX6IWBXWcW/pKz0=;
        b=XeaHZmbBP2F/hg6gLm8lIAgPGJbLwkXXsEPtSzvF+Egxl/puiR0khUMw/wYI4dewX5
         r2JySGAb45j69yyRW6yYpSGo7i9ZkdpAZvdoJcP+D8R8VpWPRtbJr0dsVWc8xSu4BsaZ
         SBdN3X7DUzT5ePPzc9WbAZJnDikxL1afpvHMlv86SoQa9DU/HE37KQS7hKuOhefW3yls
         cCmMyqux8ZR9gvgm8VZBUiDeDXj7ro2xoi2/duEHGGEf8uz5CHkoaX3X82+jLbOsOPOj
         Z0Xu0OeTJwimIpLWhx2a9vNbFyWrwrqPO54PleitKcjG7EKumqZL1/MazLvXCq+Y3mM7
         pxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790338; x=1799395138;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+1q3fvXeYjxRBxSOOUJ7qxeKo7AhX6IWBXWcW/pKz0=;
        b=XRc+9+S6FSLvM27q9W1auVAuj0a+A/UQOWVWzjrowot7tJ7zEpMF1jvj22ExkdobMt
         8JHmnhN+ANGjVjGJROD0qQB7vcQ8zD00mgMAf9N2cLtPK/NV/0A30iKHUFGt+TEHUDpm
         4WsWVMfmoeNc2Z56tbMVlYZTnmsor176H4TcZ0yAev+P5Q8zesYu8PGSlIM1ByAwDcbR
         YIX25oUuMaavxhFYFo+9PZBdGgl9ULWEEy+RtIGAIXXh0FjNUTjhKXUbSzOEy2w3LzEs
         4zHZAOpJ8JGBDFsWhjeeZhylsrknmOlCLcJnVNbSH3k99O5I0WY3JkQDD8AI0dmqTqKw
         fBEw==
X-Forwarded-Encrypted: i=1; AL+hErEp5/m5A3/xyLJHrj9WcufsuosMb/+q+3/ST9rEGgo+1JRHHM31pgjM+JS8zDuXSUo/q/Rng0EK2Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGmE9p1nUorXTmBlNaqF4z7SBPNCAfHEs7RusVwd8DHJGyOsMhi
	w6sm+SXVBvopBm6RmL/Zjp/0woWfflzdvMlTysTB7g1aPY7qVQSHgo+Z
X-Gm-Gg: AZFdTZfmXHoRSEZ/T8ve0grlkt3iEujoyRraXP4zZ+PqrVu7dNadccDGPTdF3RX1utQ
	N2kDI2PlblIEFd8Jl4HDzh4OnjEfe9sjdl6MdpVUC+H6BYXJd0Qj9N0dcxGqfs9ztmPs4eInt3J
	CMzOQ7ybLC67xrmFVS3/iMq/wLS+Pqq+zesseSe0Yp4HROIZwQ1r112SvDX7ARO937o9U6lFGvy
	6nnJmSwOuVOFyDSPqikqWhp8WyfPTrPHvQlWXg/1kfzJdUitCvoSc34uajcsRq7zAfEzn1sx5oK
	YPT7nOq2vI7WW1ngLuFGMarOGinlbcRzyb7QGVmnkHxoL9WPTQLuvYdhTlBxn3gtCFrB7NTgEcb
	xAGuOmWjFsLy0LNHg2tFrVgCmUXI1Dzyt7q1hD/q78Bti05K6euRZpE02MOpu+P260bA5esIm6M
	Ar5MZ/QMy/hREd9noKkBAQwhR2z8/F0AJ0nLn6K5wV9D5HHj3462CWID6LXfJcqXx2PnXFkA4Z4
	27smsMMUk6IoEnfJG+P2MxU9o9GnggLkZG8Kz8oUH9Suzhh04ihxHrZieGUQJ1cYwP5ri0TFXTs
	6L3AUha96a7wx2RbOk6+umI3ZofG22w/br2d1zApNKyiZtTAQZQ=
X-Received: by 2002:a05:651c:a1ae:b0:3c0:d19e:a127 with SMTP id 38308e7fff4ca-3c254b1f68bmr67780911fa.27.1798790337755;
        Thu, 31 Dec 2026 23:58:57 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:56 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] cpufreq: qcom-hw: Mark LMh IRQ unavailable if request fails
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.268-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LMh IRQ setup is optional, but a failed request leaves throttle_irq
holding an unowned IRQ number. Later cpufreq callbacks can enable,
modify or free that IRQ, and the frequency read takes the LMh branch
instead of the LUT branch. This case was noted in the linked review.

Mark the IRQ unavailable on request failure. Cpufreq can continue
without treating the failed LMh interrupt as installed.

AI helped review and draft the changes. QEMU/KUnit used an already owned
test virq to make the real IRQ core return -EBUSY, then exercised those
callbacks. No SDM845 board was tested.

Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt support")
Link: https://lore.kernel.org/r/ff263bb6-1e0b-4cd8-a1c3-82ee162427bf@oss.qualcomm.com
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and SDM845 MTP DTB; QEMU/KUnit IRQ-core
conflict and callback checks. No SDM845 board test.

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 2f731ec31774..9d690b9011e2 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -470,6 +470,7 @@ static int qcom_cpufreq_hw_lmh_init(struct cpufreq_policy *policy, int index)
 				   IRQF_ONESHOT | IRQF_NO_AUTOEN, data->irq_name, data);
 	if (ret) {
 		dev_err(&pdev->dev, "Error registering %s: %d\n", data->irq_name, ret);
+		data->throttle_irq = -ENXIO;
 		return 0;
 	}
 

