Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253453;
	b=A26rl/KVC10tNXtHT3wd6C+48QCf9EmS1l6eQAX6JRGoAUPcfzutlgGH8EEF8Se9zDZt
	 dNeFPUYT/NL9ZiyAbyGch+fpq77hgXhQiBy9vOP/8yMYOC2fVlH0S3WmxlKA4soOrGlcF
	 kz/oi6yuL2+E/ysk1KD+CG/rK0F394ctfTEkofX/60GyPxsStu6bFmI7NeF0EQbscE1Ay
	 mZFlCQ/ajglSYHcEWWzK8+NYzTpzhkS5WVPaPBXcctc+ETR3cxumMxDvbJgFwI8UFYx7H
	 bbn+/wBx/HbDnm3BxPM3jgB3akbj1QxDRsy+aW9WOo79NKX/6P8vUkWBAbNh//uvZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253453;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mailer:X-Mutt-Fcc;
	bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
	b=441WGH6Pd54klC83gD+SNsk9WteTNqXBL0OMxxee0zW07TvHyaZ2Zcj4WnJSZpPWDR2d
	 SGCQMWq9wXsaBEe5yC0c35rZ151Rdrrm1KT65gu4/FwcLVN7HSq7JORKle1r2JaBQ9aOg
	 DfBhAfBOIEtcr1s4YI19ILRU+31UTZtUEleec8AnNmaLIGHsd03BXQqPi9b9sKc17stCm
	 D9bDilpGYK2pwOBy14aWCzxz/KOde+OabFZpWGyGG06WM0gUac8IsRz96+YLM/LMqvkMB
	 Z54uJv4YIUrzLPvMSuNMKHN7bsOmv9nIammx6T1QAa3eIiwQXgXh0BOtoAxrqxBdOzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oq47nXN0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q31ywvin;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B4B606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Oq47nXN0;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q31ywvin
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797253451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
	b=Oq47nXN0fM8+3+40sHUmK5nlGGUcJL0/ucp8JwzH8vpOBGGvxK5SGU0GAt/GXC7sp6Cx64
	4TfJoVx0Y3//rgOi9+1ES7vmD3LflghqE0BrUnLVveKm0RZZya25jnvuXyB68Aw97v28ks
	q8/Y+6e3X5DA5eDFEFTJUiSmSyCjE0U=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-381-vhpLl6EqOby4Sid1C5LgzA-1; Mon, 14 Dec 2026 13:04:09 +0000
X-MC-Unique: vhpLl6EqOby4Sid1C5LgzA-1
X-Mimecast-MFC-AGG-ID: vhpLl6EqOby4Sid1C5LgzA_1797253448
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4db89ee9994so1722040f8f.2
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 05:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797253448; x=1797858248; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
        b=q31ywvinF/zMH6QYT19cvCSltVNlg/w2m6WXKjWbx+TkW1EntXCSkXjHQx/wFCTVDh
         xxLo33mi3gHVmygPtYsA3ILFCSixT42sNBSPOefDrloLnXfqqUndYGfz8JpRX5yWrcZO
         W0rdyjj/SqHQAB4cBDs3eHGd8PzAX/IaJIZ0Woao1F0ZWpMWYcv4I/fuin40mBZfbUOF
         DO6Xzs/5lIZvFb8tZxirM2clMggHTzdOgJ1z85rOe7JgrNdJ95nmpe7QWtUp82nfQz3M
         QtC06ao0awf/kIHuMiZeOUncS7qVBQe9tjSwd39QUj1jFlA0yNMMIQUqksUWbfDocXOg
         m/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253448; x=1797858248;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9Bn4WVZBJ48b8lwlm6IHtr1wDEejTw236vzGH652gk=;
        b=MMk8aNjzpWEqdIrHWmlutr+xDfbrE/M0DAY3Pdz/MvHlWcAy6nY9wox+jyv6d4LDoD
         q4b/aEw6+i+UoSnoWl/VR5q0yTm6R6YMvG1B35bMFsUzSG9P+eWhCOCg90J0b4djS3+b
         rekuZ9dCPDWWQedUTWWH78qY3O90KaFwQ0re3Lb7LiLiy/3clqM8FuvhfH+vFDEIAnUB
         fu8qxdt/b4HDW78JcT8sBxD0oLQdEqmRnYjJd3IPZbUYLSJnOxc3SQzcpuqBciOg2whx
         p2Y62pGyIdZhTU5lyVPgF7kdVm3UuG5hpqsgA8aLDEMUuKgrMboVKkazLkKjx7zZObUK
         paWw==
X-Forwarded-Encrypted: i=1; AL+hErElxHRJRisKGE+8+c7NdctUS5jvenco9iXGWL0qcHaofo57wpgyAJLa45J63S/y1T0bw7QV68tVoA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9vf6CaXr3xCTxZjwxgaeweCwd2GLTaTAYQbA4/od8qDLylxN2S
	dfh7rIcv9S4ksB797VQYiXD0xMOq3Z27z64y0kKtBovCAZtd8Sfo+NoxILzeBAfJWhvMdoMBUdT
	nDfH1lwb7YakTYHv+RkLGjqwjgWxrTtoGlkVynuUgvb7rhzWYGM3WGNsrZe49
X-Gm-Gg: AZFdTZcIOupKT1YmhiX5D2NVceOesXPynmp3xs4KQ2ARwcfSC5SusFuUslqGuGNfvaG
	qeo60EzHvFURtzwtset4RCqnTuOhBRqlqRZBEmr/Okk9hOmKorJ4VpdCwsNx5QE/UFpGisy8UW9
	mumi0QgllRegx26KDzRRRsJ/aehG2iiCWiAlIIUdiY3fucK5QA6if5k4sqqMS5vHzIUEsPEVLkG
	BYLNU5LZmz0qlvWOh9jkbJXiA3xVBfUZj09YDr/hnIQGBgqSDfUWrWYFk5UqV3beqhTYIcunyW8
	kfyNLJGiFXoEJTgJYKLumnXqdmDxpBolyGPRCU9fWWYZ1x74khxNkljKT5bwkz329O6B2jnEH5+
	5WYZgVJsAAT6+jBu32nh8oS9V6ZEB0OdJb2eJEjvnrA==
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr136806715e9.15.1797253447983;
        Mon, 14 Dec 2026 05:04:07 -0800 (PST)
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr136806035e9.15.1797253447522;
        Mon, 14 Dec 2026 05:04:07 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d91cdsm11050706f8f.23.2026.12.14.05.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:04:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:04:04 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: linux-kernel@vger.kernel.org
Cc: Andrea Arcangeli <aarcange@redhat.com>,
	Dan Williams <dan.j.williams@intel.com>,
	Dave Hansen <dave.hansen@intel.com>,
	David Hildenbrand <david@redhat.com>,
	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	Luiz Capitulino <lcapitulino@redhat.com>,
	Matthew Wilcox <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Nitesh Narayan Lal <nitesh@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Pankaj Gupta <pagupta@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
	Wei Wang <wei.w.wang@intel.com>,
	Yang Zhang <yang.zhang.wz@gmail.com>, wei qi <weiqi4@huawei.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Mel Gorman <mgorman@techsingularity.net>, linux-pm@vger.kernel.org
Subject: [PATCH v2] hibernation: clear PG_reported before saving image
Message-ID: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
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
Content-Disposition: inline
X-Mailer: git-send-email 2.51.2.2891.g4157995a80.dirty
X-Mutt-Fcc: =sent

Free buddy pages are excluded from the hibernation image, but the struct
page entries containing their PG_reported flags are saved.  If
PG_reported is set, then after resume, page reporting will never report
these pages. But this is wrong: the restore kernel may have written to
these free pages while loading the image. So if we don't re-report,
the host will not know these are free.

Clear the flag on save.

Fixes: 36e66c554b5c ("mm: introduce Reported pages")
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Dan Williams <dan.j.williams@intel.com>
Cc: Dave Hansen <dave.hansen@intel.com>
Cc: David Hildenbrand <david@redhat.com>
Cc: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: Luiz Capitulino <lcapitulino@redhat.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Nitesh Narayan Lal <nitesh@redhat.com>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Pankaj Gupta <pagupta@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Vlastimil Babka <vbabka@suse.cz>
Cc: Wei Wang <wei.w.wang@intel.com>
Cc: Yang Zhang <yang.zhang.wz@gmail.com>
Cc: wei qi <weiqi4@huawei.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
---

changes from v1:
	- avoid __ accessor as suggested by Andrew
	- tweak a commit log explaining why we should report


 kernel/power/snapshot.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2eb..3c3c9f4336181 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1274,6 +1274,11 @@ static void mark_free_pages(struct zone *zone)
 		list_for_each_entry(page, free_list, buddy_list) {
 			unsigned long i;
 
+			/*
+			 * Free page contents are not preserved across hibernation.
+			 */
+			ClearPageReported(page);
+
 			pfn = page_to_pfn(page);
 			for (i = 0; i < (1UL << order); i++) {
 				if (!--page_count) {
-- 
MST
