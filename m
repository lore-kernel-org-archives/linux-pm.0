Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134983;
	b=ZulUG8j0+wpHEfLhjaZ38ifQv/pXBFpDCJsyKSswABKZ02vPwzBezr3ZAYEdw727VKh5
	 brsEHmaHW1jOhEKG8VLBZA9cl1vyOeRYheleHTmRG1O3Xedrecnq+NizFknu5BOcPXeYy
	 X1TrH4NzycqRTO6gXQoc6xkQLsnA9vqpIqF0tBJ+OS0NMbyLo/8K823VUKTSoQGlMmSM5
	 53QUPjM5qZ7iM0ObEFspQ5e42XVnhTkeVFXhDOJZ6sir0xHA8hMkBXG3W0lA69qMJIPZ6
	 b+Njfq6KQ6l0F3gW0StKWRn6MG2WHBEsZYn+0jxKIw+qtDBNXFDp0wY42myVW/lyEng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134983;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=NaJ6xzv/zVH0ytivwzah3YZvZlOmutt36g/zUoSerjc=;
	b=3pMVGX9t8laiDqn3T5L+5YrI8GwDdfraPGiB/HE/KG3u76BPbxcTw1I8IOF6WIrD3rI2
	 +O+4FzErsTwddvpKpnnh2grO8Xo/tPYHEOkwd9Aihzc6w1UyO7/eLk+yxDzFlswKQw1zE
	 Io8TVeG1n1fOS4hBm3DuRc2c2aHyEnVMb92aDL4jOi/Nh66bafn+lBorMwlb3CpZjnA1A
	 58oBSUaEVGLQvIe03YFV4XS3jNxjNqOxN3dcOf3D9VwzxORKn7AkacZ5gukyUoEy0DgSv
	 nOG6Zk/3lJ0f8eZo0aECnEAfIpGOUe1CaRCHYCxaeyMR8eCJJ+5BBaQe/dRAEVxzLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V1eIaSaf;
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE62606A329;
	Sun, 13 Dec 2026 04:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=V1eIaSaf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797134979; bh=NaJ6xzv/zVH0ytivwzah3YZvZlOmutt36g/zUoSerjc=;
	h=From:To:Cc:Subject:Date;
	b=V1eIaSaf5lZbjEiwnkl1XqxtCF6k14uDk8dObkAy9JkUS7VAJxz/ZwLS/tvi3Yfew
	 Dz3fgnm5aciLNN46w8mTY0/73RVMYU0r9B5EVT5swZ7YXiRrGsMroW5j2wtXyyvcQR
	 /oU4OTCNCHObx4C2v1QYoPtAyUUXal0+nrCUvbsw=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 2603BCF4; Sun, 13 Dec 2026 12:09:32 +0800
X-QQ-mid: xmsmtpt1797134972tuvgzvnv6
Message-ID: <tencent_7B50D7A58241681DBE0CCDBF45EEF4C4BD05@qq.com>
X-QQ-XMAILINFO: NC4p7XQIBeahSi4kL5Z5UoeTDqPW0TO0CAX80Sc3SoRGfHYxMbG/mkhcZ4yN0V
	 KS55QVn+4VtK3ExANlKrpVIivk/7+Xzfq/e+QNGzab7Uk5YIw5IKXCpW8iwJObp+9YH2ZtOJLhLX
	 0+jdM0rhZh3uYYIA1umvbmqBCoXZ01sGgycBlSOFOYbNxB6z+DFMNMq0TJeOjFahieALiqv6hKTz
	 3/GK5I7N6koEludzh4gxuZFmdFk+3A9y0h2xMwF6jAEQGnsxuTWQqcxuUEXwVljmkBuRwxJf6LfR
	 ou5XffxP50U7h8HXeKNwBwsHgdXCYp+yXLA4ktUklymPC0GdbXNfnu7hlPhzWA0Y+s3HTF73ux4Z
	 pmkt63qbCiSHHAHU9LoqnrgRxYBTO3pXvHxVdzsKEnnUXxetBMyTvWdT85m85FMHsSUVv4DmTny8
	 RroD+XtUm6HeY8ribQ++HFJRFWPQJuz+V2y2nNbgNrQnEAwd1U1C5pxRvPOBhv1VN3Lnj+NSxq/A
	 mlq7F1XdU20pqI5rZ1KtT060/3B+FmIOmNVty1PPeycxNk6Ta5YLJ0bdITMQJhaIAHqm3YSX1DxB
	 wZyr7mbMDlx1/2/xiWhDbARdRVTkmk9Pklm56OWvc4oM2LKUi8cJqzQbs4t6WyNJ/b5Y8BDURMDL
	 3xeUNdgjqU5ogSVGR/ZZB5H2P19NAhQ+YZiJY4E949Z79iQbEV85THvcOEVeiOQVgv/EqXNhgvlW
	 S8E69acgctURW3FzXjDwuDyv7Mdf9mQ/XpY8dQUcUiBuKdkEAEAI8b1LCHlSQZGMq1ooZ8xkrJjK
	 q/p3HjVb4d6X87O8X+J7wqFofte1AL9zQaW7uxg4hKS4NQy6kprBngVSyiYNab0zOWnKmqUquJq0
	 mM9uhuGSqv/If1BaFnkUCQ2owmxOhlTpYKlaC/fEEfbyyBkZr29epGNt3JAAPixzU4i+5QZlK/iA
	 PqV7kK+6IlRPqv4Xgb6OWg4/VzuSBGYL170gUESsev621J6jrkh/EdAx4taJUVpZOljYgtvC128z
	 g+lDDlK/q6pt83WImNheg0z+k4VKfq3jc+hofp3Lfv55ujBspLP+vwSIV07/8to6dNWrQGUw2jHN
	 pWoCNZRMYfm++SYEE=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Jingyi Sun <1045704958@qq.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] pmdomain: governor: avoid 32-bit overflow in cpu_system_power_down_ok()
Date: Sun, 13 Dec 2026 12:09:28 +0800
X-OQ-MSGID: <20261213040928.29707-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

In cpu_system_power_down_ok(), cpu_wakeup_latency_qos_limit() returns an
s32 microsecond value and NSEC_PER_USEC is 1000L.  On 32-bit
architectures where long is 32 bits, the multiplication is performed in
signed 32-bit arithmetic before widening to s64.

With the default PM QoS limit (PM_QOS_CPU_LATENCY_DEFAULT_VALUE =
2000 * USEC_PER_SEC = 2,000,000,000 us), the product overflows 32-bit
signed long to -1,454,759,936 ns (< 0).  As a result, the check
"latency_ns <= constraint_ns" fails for every power state and
cpu_system_power_down_ok() always returns false on 32-bit systems under
the default QoS setting.

Cast the return value of cpu_wakeup_latency_qos_limit() to s64 before
multiplying by NSEC_PER_USEC, matching min_dev_latency_ns just below in
the same function.

Fixes: 8e7de6dc4209 ("pmdomain: Respect the CPU system wakeup QoS limit for s2idle")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/pmdomain/governor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/governor.c b/drivers/pmdomain/governor.c
index 38bba24ec26e..4172f2016ae6 100644
--- a/drivers/pmdomain/governor.c
+++ b/drivers/pmdomain/governor.c
@@ -460,7 +460,7 @@ static int check_device_qos_latency(struct device *dev, void *data)
 
 static bool cpu_system_power_down_ok(struct dev_pm_domain *pd)
 {
-	s64 constraint_ns = cpu_wakeup_latency_qos_limit() * NSEC_PER_USEC;
+	s64 constraint_ns = (s64)cpu_wakeup_latency_qos_limit() * NSEC_PER_USEC;
 	struct generic_pm_domain *genpd = pd_to_genpd(pd);
 	int state_idx = genpd->state_count - 1;
 	s32 min_dev_latency = PM_QOS_RESUME_LATENCY_NO_CONSTRAINT;
-- 
2.43.0

