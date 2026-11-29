Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912755;
	b=TUt4wtLykTw7X60ArqMZWkNx8bGqoEFBamMbAQjUynK16oOFdlYdzDXPHmID5Ok3WMeE
	 3Nm+EC7xXT1OkMbcfXDXqFFCMNHqSZjwiKDcxUR/UEYEBppSLLnfyodJNbTer1oqLKIM6
	 yRK796u2h619FbWThUxeeAmF9hdSYIcoI6tEuumOqrAEq0RDW4UZmu0RWZFzeYrD16MAg
	 bAzvPjpzXoS25MylCD+xRzX+X3yAKyyKvABKlw2jlYJp0+jzZpO9r23mhW96q7Lw6kCEJ
	 gM2Z1JB3xbuXIA6I+/O7DLb9axnG8s6v9WnF3F5pUaiPTbygGbVbNg2JGHmnxn+nuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912755;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=OXbi3fCLRKeZkARZM/pNv28Nuwom7TogslR5xvgOaM0=;
	b=Gc3qB0SID0i0UJKB7BAHMXZYmHdgY04RNBhoRHXxKXB3Fn7O8YDY1pb9BoOXqzwBGBjl
	 k2hNdgJKAK/nql6VS0mIJ6QbL4Nfq5y2LCOcaLXtemY1y/lijyuzLxbz/kl0lWsg5XEIh
	 8Nfp9kVqL7euQPMIG441V2gKGp30qbJ653ckz7ZPBSZgA2Yw6zZvjT0G9bytMWbWeYcGu
	 NwW4mZlN9D6i32JTItRNlEHQFaU50G2t8fNaVaULkbBhu1yYWVFIWS7tlukYaKh/xROBB
	 Jx2FiAeBy3lV7Afg7f958t93X1xQzeG8M7x5bcghuSyjGY1TKPCT91hwCDzVe4ZkpJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="plziR/Wi";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60365606A31C;
	Sun, 29 Nov 2026 00:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60365606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=plziR/Wi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=OXbi3fCLRKeZkARZM/pNv
	28Nuwom7TogslR5xvgOaM0=; b=plziR/WivoDQ1p4GgEbqqPdHBdkJhujm9mxNS
	JFinpg0TunXO4QV10oIf1JCjgazRe+VCBw8wY+N77N9tk5iwRp2q68HQO+73/t9y
	3br4d6zTi7NObMfAoQX7HbGhSIM/9r+I0w9vFwmuB736sKV9xvLt8WmRXcADpB0g
	hq+Cd0=
Received: from [127.0.1.1] (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgBX1DgudAtrji4KAQ--.1334S2;
	Sun, 29 Nov 2026 08:39:10 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: linux-pm@vger.kernel.org
Cc: Sebastian Reichel <sre@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] power: supply: qcom_battmgr: do not report power_now on SM8750
Date: Sun, 29 Nov 2026 08:39:10 +0800
Message-ID: <179591275081.1950356.3705166610865085128@mail.ustc.edu.cn>
In-Reply-To: <20261027132949.242685-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261013002124.332111-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261027132949.242685-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:3pYKCgBX1DgudAtrji4KAQ--.1334S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYr7k0a2IF6FyUM7kC6x804xWl14x267AK
	xVWUJVW8JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I
	6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr
	1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY
	62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7V
	C2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxAIw28I
	cxkI7VAKI48JMxAqzxv26xkF7I0En4kS14v26r126r1DMxC20s026xCaFVCjc4AY6r1j6r
	4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF
	67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2I
	x0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2
	z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73Uj
	IFyTuYvjxUcvtCUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREGB2sLZCEC1wAFsk

A gentle ping on this one -- it has been quiet for about a month.

The problem is unchanged on current master (7.4-rc4): qcom_battmgr still
publishes POWER_SUPPLY_PROP_POWER_NOW unconditionally, and on SM8750 the
reported rate is not meaningful for the charger manager, so userspace sees a
bogus power_now.  The change is a one-liner gating the property to the
platforms where it is valid.

If the base has drifted too far I'm happy to rebase and resend; otherwise any
pointer on the preferred shape would help.

(AI-assisted; I reviewed the patch and it was built and tested on the
hardware.)

Thanks,
Qianhui

