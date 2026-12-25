Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.205.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216482;
	b=eUyTluJtGG6UvvZu+wgfuPpJeii1ED1kQsjopwggC/hQX28OosVqxrTxeAc1eLCquAIe
	 nkmyVMAAUb7fkF6+LNOecE7BlyJyMVV7FP+Mz81kVwfiZMV2c5j0P2NhJz3cwisbUVfAo
	 DodwWNfluSz/grdCCGtJ5dUDtdqEjxNxNw8/pbf3L0jB8jEhKAu2adevuHn3iRk8NWku/
	 vVnpyUVTKcVi0dr3IdiFfJww//c2yrllBPPqRTuaVC3S2GGbMXGxZcxrYPfJXo5Wc1ep9
	 B+k+fpOvI/2gXdQcLMt1r5SUjMHvFzpVweGw6UpHav1lzA0dmirt3dvxKubkCUUMOIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216482;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=q3pXMql+H05MMRm60ydInLS1gAebPbiir1JD8rUfP34=;
	b=CbZX57X953iSlpPH/kxcJs+WZt4nU23z4WLztgbCIddFD05tSLuXo4ItbCOakVGDT9oN
	 +VE8mGjt8n8gvWK5/oO098agSuTXmqFUduTP55FJCVUkWvOjgIjoFO/Mu+ajRLtrLX/uQ
	 DcAV7y72tFpTQe+T3h9mwgW6oasQLwgpCKfPV1+mzN3w7theSJaCGhV8ZgPSD2lZ0zYsT
	 BcYfRe8VzYJB5ElIsCAAzaGVKZcZQfQ3zufNzwKlGWI7V06fYCpQmzqIQjCCemtUtb1UZ
	 j9bIuF/rwGuYECt2PxngsiCyzq8kaDIFQHQdZA4FWirbKObGUOph7xphKsbuDV/aqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=avride.ai;
	spf=pass smtp.mailfrom=gerasiov.net;
	arc=none smtp.remote-ip=78.46.205.176
Received: from mail.gerasiov.net (gans.gerasiov.net [78.46.205.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810E8606A31A;
	Fri, 25 Dec 2026 16:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=avride.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gerasiov.net
Received: from fran.gerasiov.net (unknown [46.121.145.175])
	by mail.gerasiov.net (Postfix) with ESMTPSA id 35762183130;
	Fri, 25 Dec 2026 18:34:38 +0200 (IST)
Authentication-Results: mail.gerasiov.net;
	auth=pass smtp.auth=relay-fran smtp.mailfrom=gq@fran.gerasiov.net
Received: (nullmailer pid 1344068 invoked by uid 1000);
	Fri, 25 Dec 2026 16:34:34 -0000
From: Alexander Gerasiov <gerasiov@avride.ai>
To: congnt264@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, Mikko Perttunen <mperttunen@nvidia.com>, Fan Wu <fanwu01@zju.edu.cn>, Song Li <songl@zju.edu.cn>, linux-pm@vger.kernel.org, linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal/drivers/tegra-bpmp: cancel update work on remove
Date: Fri, 25 Dec 2026 18:34:34 +0200
Message-ID: <20261225163434.1344057-1-gerasiov@avride.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225123558.944660-1-congnt264@gmail.com>
References: <20261225123558.944660-1-congnt264@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Fri, 25 Dec 2026 19:35:58 +0700, Cong Nguyen wrote:
> Cancel each zone's tz_device_update_work after tegra_bpmp_free_mrq().

Fan Wu sent a functionally identical fix in September. I found no
replies to it in Patchwork, and it is not in mainline or linux-next:

https://lore.kernel.org/all/20260909152505.712508-1-fanwu01@zju.edu.cn/

That version also has "Cc: stable@vger.kernel.org". Rafael, Daniel,
could you please pick up one of the two?

I can reproduce the bug with a KUnit test on UML with KASAN, on 7.3.10.
The test runs the real driver and thermal core against a fake BPMP. It
keeps the trip work pending on a blocked workqueue, removes the device
and then unblocks the queue. Without the fix, the workqueue code and
then the driver access the freed zone. The report from the driver
(shortened):

  BUG: KASAN: slab-use-after-free in tz_device_update_work_fn+0x8b/0x90
  Read of size 8 at addr 0000000061e63440 by task kworker/u4:0/7
  Workqueue: tegra-bpmp-thermal-test tz_device_update_work_fn
  Call Trace:
   tz_device_update_work_fn+0x8b/0x90
   process_one_work+0x6c4/0xf50
   worker_thread+0x51d/0x10c0
   kthread+0x36e/0x560
   new_thread_handler+0xce/0x130

With either patch applied the work does not run after remove, and there
are no KASAN reports. I have not tested this on Tegra hardware.

Tested-by: Alexander Gerasiov <gerasiov@avride.ai> # KUnit on UML

Regards,
Alexander
